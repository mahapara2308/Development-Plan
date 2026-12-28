output "instance_id" {
  description = "Created EC2 instance ID"
  value       = aws_instance.ec2.id
}

output "public_ip" {
  description = "Public IP address"
  value       = aws_instance.ec2.public_ip
}

output "private_ip" {
  description = "Private IP address"
  value       = aws_instance.ec2.private_ip
}

output "security_group_id" {
  description = "Security Group ID"
  value       = aws_security_group.ec2_sg.id
}