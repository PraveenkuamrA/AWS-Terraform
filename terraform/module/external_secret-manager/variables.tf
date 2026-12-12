variable "oidc_provider_arn" {
  description = "EKS oidc_provider_arn"
  type        = string
  default     = module.eks.eks_cluster_oidc_issuer_url
}

variable "aws_account_id" {
  description = " Account ID" 
  type = string
  default = "502869771573"
} 

