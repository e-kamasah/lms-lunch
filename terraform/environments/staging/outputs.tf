output "staging_subnet_id" {
  description = "ID of the Staging public subnet"
  value       = module.staging_subnet.subnet_id
}

output "staging_route_table_id" {
  description = "ID of the Staging route table"
  value       = module.staging_subnet.route_table_id
}

output "vpc_id" {
  description = "ID of the shared VPC"
  value       = data.aws_vpc.existing.id
}

output "staging_iam_role_name" {
  description = "Name of the Staging EC2 IAM role"
  value       = module.ec2_iam.role_name
}

output "staging_security_group_id" {
  description = "ID of the Staging security group"
  value       = module.security_group.security_group_id
}

output "staging_instance_id" {
  description = "ID of the Staging EC2 instance"
  value       = module.ec2.instance_id
}

output "staging_public_ip" {
  description = "Public IP of the Staging EC2 instance"
  value       = module.ec2.public_ip
}

output "staging_public_dns" {
  description = "Public DNS of the Staging EC2 instance"
  value       = module.ec2.public_dns
}