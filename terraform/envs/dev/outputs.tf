output "eks_cluster_name" {
  description = "EKS cluster name"
  value       = module.eks.eks_cluster_name
}

output "to_configure_kubectl" {
  description = "EKS cluster name"
  value       = module.eks.to_configure_kubectl
}
