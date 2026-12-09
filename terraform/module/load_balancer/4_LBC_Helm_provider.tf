# Datasource: EKS Cluster Auth 
data "aws_eks_cluster_auth" "cluster" {
  name = var.eks_cluster_id
}

data "endpoint" "eks_cluster_endpoint" {
  name = var.eks_cluster_endpoint
} 

data "cert" "eks_cluster_certificate_authority_data" { 
  name = var.eks_cluster_certificate_authority_data
}

# HELM Provider
provider "helm" {
  kubernetes {
    host                   = data.endpoint.eks_cluster_endpoint
    cluster_ca_certificate = base64decode(data.cert.eks_cluster_certificate_authority_data)
    token                  = data.aws_eks_cluster_auth.cluster.token
  }
}

provider "kubernetes" {
  host = var.eks_cluster_endpoint
  cluster_ca_certificate = base64decode(var.eks_cluster_certificate_authority_data)
  token = data.aws_eks_cluster_auth.cluster.token
}
