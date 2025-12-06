
locals {
  owners      = var.business_divsion
  environment = var.environment
  name        = "${var.business_divsion}-${var.environment}"
  common_tags = {
    owners      = local.owners
    environment = local.environment
  }
  eks_cluster_name = "${local.name}-${var.cluster_name}"
}


data "aws_availability_zones" "available" {}
data "aws_region" "current" {}


module "vpc" {
  source = "./modules/vpc"
}

module "ec2-bastion-access" {
  source         = "./modules/ec2"
  public_subnets = module.vpc.public_subnets
  vpc_id         = module.vpc.vpc_id
  module_vpc     = module.vpc
}

module "eks" {
  source         = "./modules/eks"
  public_subnets = module.vpc.public_subnets
}