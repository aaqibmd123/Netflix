# terraform/environments/prod/main.tf
module "networking" {
  source   = "../../modules/networking"
  vpc_cidr = "10.2.0.0/16"
}

module "eks" {
  source       = "../../modules/eks"
  cluster_name = "netflix-prod"
  role_arn     = "arn:aws:iam::123456789012:role/EKSClusterRole"
}

module "ecr" {
  source    = "../../modules/ecr"
  repo_name = "netflix-prod"
}