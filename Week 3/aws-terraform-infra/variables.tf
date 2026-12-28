variable "aws_region" {
  description = "AWS deployment region"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "ami_id" {
  description = "Amazon Linux 2023 AMI ID"
  type        = string
}

variable "vpc_id" {
  description = "Existing AWS VPC ID"
  type        = string
}

variable "subnet_id" {
  description = "Existing public subnet ID"
  type        = string
}