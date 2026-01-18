module "vpc" {
  source          = "./modules/vpc"
  vpc_cidr        = var.vpc_cidr
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
  env             = var.env
  availability_zones = var.availability_zones
  private_subnet_az  = var.private_subnet_az
}

module "security_groups" {
  source   = "./modules/security-groups"
  vpc_id   = module.vpc.vpc_id
  my_ip    = var.my_ip
  app_port = var.app_port
  env      = var.env
}


module "bastion" {
  source        = "./modules/ec2"
  name          = "bastion"
  subnet_id     = module.vpc.public_subnet_ids[0]
  sg_id         = module.security_groups.bastion_sg_id
  instance_type = var.instance_type
  key_name      = var.key_name
  public_ip     = true
  env           = var.env
  use_ecs_ami   = false
  ami           = "ami-02b8269d5e85954ef" 
}


module "private_ec2" {
  source            = "./modules/ec2"
  name              = "app"
  subnet_id         = module.vpc.private_subnet_ids[0]
  sg_id             = module.security_groups.private_sg_id
  instance_type     = var.instance_type
  key_name          = var.key_name
  public_ip         = false
  env               = var.env
  use_ecs_ami       = true
  ecs_cluster_name  = "app-cluster-${var.env}"
  instance_profile  = "ecsInstanceRole"
}



module "alb" {
  source            = "./modules/alb"
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids
  alb_sg_id         = module.security_groups.alb_sg_id
  app_port          = var.app_port
  env               = var.env
}


module "ecs_task" {
  source    = "./modules/ecs-task"
  image_url = var.image_url
  env       = var.env
  region    = var.region
}


module "ecs_service" {
  source               = "./modules/ecs-service"
  cluster_id           = module.ecs_cluster.cluster_id
  task_definition_arn  = module.ecs_task.task_definition_arn
  target_group_arn     = module.alb.target_group_arn
  alb_listener         = module.alb.listener_arn
  private_subnet_ids   = module.vpc.private_subnet_ids
  ecs_task_sg_id       = module.security_groups.ecs_task_sg_id
  env                  = var.env
}


module "iam" {
  source = "./modules/iam"
}

module "ecs_cluster" {
  source = "./modules/ecs-cluster"
  env    = var.env
}
