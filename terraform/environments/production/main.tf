data "aws_vpc" "existing" {
  filter {
    name   = "tag:Name"
    values = ["lms-dev-vpc"]
  }
}

data "aws_internet_gateway" "existing" {
  filter {
    name   = "attachment.vpc-id"
    values = [data.aws_vpc.existing.id]
  }
}

module "ec2_iam" {
  source = "../../modules/iam"

  role_name = "lms-production-ec2-role"
}

module "production_subnet" {
  source = "../../modules/subnet"

  vpc_id              = data.aws_vpc.existing.id
  internet_gateway_id = data.aws_internet_gateway.existing.id

  subnet_cidr       = var.production_subnet_cidr
  availability_zone = var.availability_zone
  subnet_name       = "lms-production-subnet"
}

module "security_group" {
  source = "../../modules/security_group"

  security_group_name = "lms-production-sg"
  vpc_id              = data.aws_vpc.existing.id
}

data "aws_ssm_parameter" "amazon_linux_2023" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

module "ec2" {
  source = "../../modules/ec2"

  instance_name         = "lms-production-ec2"
  instance_type         = var.instance_type
  ami_id                = data.aws_ssm_parameter.amazon_linux_2023.value
  subnet_id             = module.production_subnet.subnet_id
  security_group_id     = module.security_group.security_group_id
  instance_profile_name = module.ec2_iam.instance_profile_name
}

data "aws_ecr_repository" "lms_app" {
  name = "lms-app"
}

module "github_actions" {
  source = "../../modules/github_actions"

  role_name         = "lms-github-actions-production-role"
  github_repository = "e-kamasah/lms-lunch"
  github_branch     = "main"

  ecr_repository_arn = data.aws_ecr_repository.lms_app.arn
  ec2_instance_id    = module.ec2.instance_id
}