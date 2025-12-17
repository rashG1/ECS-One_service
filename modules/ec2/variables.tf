variable "name" {}
variable "subnet_id" {}
variable "sg_id" {}
variable "instance_type" {}
variable "key_name" {}
variable "public_ip" {
  type    = bool
  default = false
}
variable "env" {}
