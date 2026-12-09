# Input Variables - Placeholder file
# AWS Region
variable "aws_region" {
  description = "Region in which AWS Resources to be created"
  type = string
  default = "us-east-1"  
}
# Environment Variable
variable "environment" {
  description = "Environment Variable used as a prefix"
  type = string
  default = "dev"
}
# Business Division
variable "business_divsion" {
  description = "Business Division in the large organization this Infrastructure belongs"
  type = string
  default = "EKS"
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

# VPC id 
variable "vpc_id" {
  description = "VPC id "
  type = string
}

variable "aws_iam_openid_connect_provider_arn" {
  description = " aws_iam_openid_connect_provider_arn "
  type        = string
}

variable "aws_iam_openid_connect_provider_extract_from_arn" {
  description = "aws_iam_openid_connect_provider_extract_from_arn" 
  type = string
}
