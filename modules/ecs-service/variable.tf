variable "cluster_id" {}
variable "task_definition_arn" {}
variable "target_group_arn" {}
variable "alb_listener" {}
variable "env" {}

variable "private_subnet_ids" {
  type = list(string)
}

variable "ecs_task_sg_id" {
  type = string
}
