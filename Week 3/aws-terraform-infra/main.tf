resource "aws_iam_role" "ec2_ssm_role" {

  name = "terraform-ec2-ssm-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Effect = "Allow"

      Principal = {
        Service = "ec2.amazonaws.com"
      }

      Action = "sts:AssumeRole"
    }]
  })

  tags = {
    Name      = "terraform-ec2-ssm-role"
    ManagedBy = "Terraform"
  }
}

resource "aws_iam_role_policy_attachment" "ssm" {

  role = aws_iam_role.ec2_ssm_role.name

  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_instance_profile" "ec2_profile" {

  name = "terraform-ec2-ssm-profile"

  role = aws_iam_role.ec2_ssm_role.name
}

module "ec2" {

  source = "./modules/ec2"

  ami_id               = var.ami_id
  instance_type        = var.instance_type
  vpc_id               = var.vpc_id
  subnet_id            = var.subnet_id
  instance_name        = "terraform-dev-server"
  environment          = var.environment
  iam_instance_profile = aws_iam_instance_profile.ec2_profile.name

  depends_on = [
    aws_iam_role_policy_attachment.ssm
  ]
}