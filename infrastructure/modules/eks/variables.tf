# terraform/modules/eks/variables.tf
variable "cluster_name" {
  type = string
}

variable "role_arn" {
  type = string
}