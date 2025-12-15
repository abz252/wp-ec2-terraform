resource "aws_instance" "instance1" {
  ami           = var.ami
  instance_type = var.instance_type
  security_groups = [aws_security_group.default_security_group.name]
  user_data = file("${path.module}/web_app.sh")

}
