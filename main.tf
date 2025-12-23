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
}

module "private_ec2" {
  source        = "./modules/ec2"
  name          = "app"
  subnet_id     = module.vpc.private_subnet_ids[0]
  sg_id         = module.security_groups.private_sg_id
  instance_type = var.instance_type
  key_name      = var.key_name
  public_ip     = false
  env           = var.env
}


module "alb" {
  source            = "./modules/alb"
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids
  alb_sg_id         = module.security_groups.alb_sg_id
  instance_id       = module.private_ec2.instance_id
  app_port          = var.app_port
  env               = var.env
}
