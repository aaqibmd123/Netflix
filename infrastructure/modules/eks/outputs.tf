# terraform/modules/eks/outputs.tf
output "cluster_endpoint" {
  value = aws_eks_cluster.eks_cluster.endpoint
}