resource "aws_launch_template" "web" {
  name_prefix            = "prod-web-"
  image_id               = var.web_ami_id
  instance_type          = "t3.large"
  vpc_security_group_ids = [aws_security_group.web.id]
}

resource "aws_autoscaling_group" "web" {
  name                = "prod-web"
  min_size            = 4
  desired_capacity    = 4
  max_size            = 10
  vpc_zone_identifier = var.private_subnet_ids
  target_group_arns   = [var.web_target_group_arn]

  launch_template {
    id      = aws_launch_template.web.id
    version = "$Latest"
  }
}

resource "aws_instance" "bastion" {
  ami                    = var.web_ami_id
  instance_type          = "t3.micro"
  subnet_id              = var.public_subnet_id
  vpc_security_group_ids = [aws_security_group.bastion.id]
}
