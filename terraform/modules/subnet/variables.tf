variable "vpc_id" {
  description = "ID of the existing VPC"
  type        = string
}

variable "subnet_cidr" {
  description = "CIDR block for the subnet"
  type        = string
}

variable "availability_zone" {
  description = "Availability Zone for the subnet"
  type        = string
}

variable "subnet_name" {
  description = "Name of the subnet"
  type        = string
}

variable "internet_gateway_id" {
  description = "ID of the existing VPC Internet Gateway"
  type        = string
}