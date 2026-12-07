variable "instance_type" {
  description = "EC2 instance type for Production"
  type        = string
  default     = "t3.micro"
}

variable "production_subnet_cidr" {
  description = "CIDR block for the Production subnet"
  type        = string
  default     = "10.0.3.0/24"
}

variable "availability_zone" {
  description = "AWS Availability Zone"
  type        = string
  default     = "us-east-1a"
}