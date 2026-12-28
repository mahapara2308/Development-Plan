# Security Group

resource "aws_security_group" "ec2_sg" {

  name        = "${var.instance_name}-sg"
  description = "Security Group for Terraform EC2"
  vpc_id      = var.vpc_id

  # Allow outbound traffic for package downloads and SSM

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "${var.instance_name}-sg"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}


# EC2 Instance

resource "aws_instance" "ec2" {

  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id

  vpc_security_group_ids = [
    aws_security_group.ec2_sg.id
  ]

  iam_instance_profile = var.iam_instance_profile

  associate_public_ip_address = true

  root_block_device {
    volume_size = 8
    volume_type = "gp3"
    encrypted   = true
  }

  tags = {
    Name        = var.instance_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}