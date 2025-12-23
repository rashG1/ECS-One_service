variable "vpc_cidr" {}
variable "public_subnets" {
  type = list(string)
}
variable "private_subnets" {
  type = list(string)
}
variable "env" {}

variable "availability_zones" {
  type =list(string)
}
variable "private_subnet_az" {
  type = string
}


