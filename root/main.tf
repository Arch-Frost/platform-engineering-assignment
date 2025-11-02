terraform {
  required_version = ">= 1.4"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# networking
module "networking" {
  source = "../modules/networking"
  name_prefix = var.name_prefix
  vpc_cidr = var.vpc_cidr
  # you can pass specific AZs or let provider choose (we'll pass var.azs)
  azs = var.azs
  public_subnet_cidrs = var.public_subnet_cidrs
  admin_cidr_blocks = var.admin_cidr_blocks
}

# compute: choose an AMI with a data source
data "aws_ami" "linux" {
  most_recent = true
  owners      = ["amazon"] # Amazon Linux 2
  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

module "compute" {
  source = "../modules/compute"
  subnet_ids = module.networking.public_subnet_ids
  app_sg_id  = module.networking.app_sg_id
  instance_type = var.instance_type
  desired_count = var.desired_count
  ami = data.aws_ami.linux.id
  name_prefix = var.name_prefix
}

# load balancer
module "lb" {
  source = "../modules/load_balancer"
  subnet_ids = module.networking.public_subnet_ids
  lb_sg_id   = module.networking.lb_sg_id
  target_instance_ids = module.compute.instance_ids
  vpc_id = module.networking.vpc_id
  name_prefix = var.name_prefix
}

output "alb_dns" {
  value = module.lb.alb_dns_name
}
