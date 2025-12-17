variable "region" { default = "eu-north-1" }
variable "env" { default = "assignment" }

variable "vpc_cidr" { default = "10.70.0.0/16" }

variable "public_subnets" { default = ["10.70.1.0/24", "10.70.2.0/24"] }
variable "private_subnets" { default = ["10.70.3.0/24"] }

variable "instance_type" { default = "t3.small" }
variable "key_name" { default = "RashAppKey" }
variable "my_ip" { default = "112.134.138.208/32" }
variable "app_port" { default = 3000 }
