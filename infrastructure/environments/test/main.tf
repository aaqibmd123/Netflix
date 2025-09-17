# terraform/environments/test/main.tf
module "networking" {
  source   = "../../modules/networking"
  vpc_cidr = "10.1.0.0/16"
}

module "eks" {
  source       = "../../modules/eks"
  cluster_name = "netflix-test"
  role_arn     = "arn:aws:iam::123456789012:role/EKSClusterRole"
}

module "ecr" {
  source    = "../../modules/ecr"
  repo_name = "netflix-test"
}