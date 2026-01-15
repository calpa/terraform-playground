provider "aws" {
  region = var.region
}

# Backend EC2 Instance
resource "aws_instance" "backend" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public[0].id
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.backend.id]
  
  user_data = base64encode(templatefile("${path.module}/backend_user_data.sh", {
    backend_port = var.backend_port
  }))

  tags = {
    Name = "backend-instance"
  }
}

# Frontend EC2 Instance
resource "aws_instance" "frontend" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public[1].id
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.frontend.id]
  
  user_data = base64encode(templatefile("${path.module}/frontend_user_data.sh", {
    frontend_port = var.frontend_port
    backend_url   = "http://${aws_lb.nlb.dns_name}:${var.backend_port}"
  }))

  tags = {
    Name = "frontend-instance"
  }
}
