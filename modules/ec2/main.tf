resource "aws_instance" "this" {
  ami                         = "ami-02b8269d5e85954ef"
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  key_name                    = var.key_name
  associate_public_ip_address = var.public_ip
  vpc_security_group_ids       = [var.sg_id]

  tags = { Name = "${var.name}-${var.env}" }
}


resource "aws_eip" "this" {
  count    = var.public_ip ? 1 : 0
  instance = aws_instance.this.id
 
}

output "instance_id" { value = aws_instance.this.id }
output "public_ip" {
  value = var.public_ip ? aws_eip.this[0].public_ip : aws_instance.this.public_ip
}
output "private_ip" { value = aws_instance.this.private_ip }
