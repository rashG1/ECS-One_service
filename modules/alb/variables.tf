variable "vpc_id" {}
variable "public_subnet_ids" {
  type = list(string)
}
variable "alb_sg_id" {}
variable "instance_id" {}
variable "app_port" {}
variable "env" {}
