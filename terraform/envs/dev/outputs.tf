output "eks_cluster_name" {
  description = "EKS cluster name"
  value       = module.eks.eks_cluster_name
}

output "to_configure_kubectl" {
  description = "EKS cluster name"
  value       = module.eks.to_configure_kubectl
}

output "db_endpoint" {
  description = "RDS endpoint including port"
  value       = module.rds.db_instance_endpoint
}

output "db_address" {
  description = "RDS hostname"
  value       = module.rds.db_instance_address
}

