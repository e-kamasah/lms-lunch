
variable "role_name" {
  description = "Name of the GitHub Actions IAM role"
  type        = string
}

variable "github_repository" {
  description = "GitHub repository allowed to assume this role"
  type        = string
}

variable "github_branch" {
  description = "GitHub branch allowed to assume this role"
  type        = string
}


variable "ecr_repository_arn" {
  description = "ARN of the ECR repository GitHub Actions can access"
  type        = string
}

variable "ec2_instance_id" {
  description = "ID of the EC2 instance GitHub Actions can deploy to"
  type        = string
}
