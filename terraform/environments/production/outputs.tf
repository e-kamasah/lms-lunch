output "vpc_id" {
  description = "ID of the existing VPC"
  value       = data.aws_vpc.existing.id
}

output "production_subnet_id" {
  description = "ID of the Production subnet"
  value       = module.production_subnet.subnet_id
}

output "production_ec2_instance_id" {
  description = "ID of the Production EC2 instance"
  value       = module.ec2.instance_id
}

output "production_ec2_public_ip" {
  description = "Public IP of the Production EC2 instance"
  value       = module.ec2.public_ip
}

output "github_actions_role_arn" {
  description = "ARN of the Production GitHub Actions role"
  value       = module.github_actions.role_arn
}