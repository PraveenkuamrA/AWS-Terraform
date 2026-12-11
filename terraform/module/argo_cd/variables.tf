

variable "eks_name" {
  description = "EKS clustern name"
  type        = string
}

##cluster Name
variable "eks_cluster_id" {
  description = "eks cluster id"
  type = string
}

# cluster end point

variable "eks_cluster_endpoint" {
  description = "eks_cluster_endpoint "
  type        = string
}


# cluster_certificate_authority_data

variable "eks_cluster_certificate_authority_data" {
  description = "eks_cluster_certificate_authority_data"
  type = string
}

variable "alb_controller_ready" {
  type = string
}
