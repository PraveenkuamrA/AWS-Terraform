locals {
  project = "pharma"
  env     = "dev"
  region  = "us-east-1"
}

data "aws_caller_identity" "current" {}


module "vpc" {
  source = "../../module/vpc"

  #project = local.project 
  #env = local.env
  # region = local.region 
  environment_name = "dev"
  aws_region       = "us-east-1"
  vpc_cidr         = "10.0.0.0/16"
  subnet_newbits   = 8
}

module "eks" {
  source = "../../module/eks"
  depends_on = [
    module.vpc
  ]
  #project            = local.project
  #env                = local.env

  # AWS Region and Environment
  aws_region         = "us-east-1"
  environment_name   = "dev"
  business_division  = "demo"
  vpc_id             = module.vpc.vpc_id
  subnet_ids         = module.vpc.private_subnet_ids
  public_subnet_ids  = module.vpc.public_subnet_ids
  private_subnet_ids = module.vpc.private_subnet_ids

  # EKS Cluster 
  cluster_name              = "eksdemo1"
  cluster_service_ipv4_cidr = "172.20.0.0/16"
  cluster_version           = "1.33"

  # EKS Cluster Access Control
  cluster_endpoint_private_access      = false
  cluster_endpoint_public_access       = true
  cluster_endpoint_public_access_cidrs = ["0.0.0.0/0"]

  # EKS Node Group Configuration
  node_instance_types = ["t2.small"]
  node_capacity_type  = "SPOT"
  node_disk_size      = 20
}


module "load_balancer" {
  source = "../../module/load_balancer"
  #project            = local.project
  #env                = local.env

  aws_region                                       = "us-east-1"
  environment                                      = "dev"
  business_divsion                                 = "demo"
  eks_cluster_id                                   = module.eks.eks_cluster_id
  eks_cluster_endpoint                             = module.eks.eks_cluster_endpoint
  eks_cluster_certificate_authority_data           = module.eks.eks_cluster_certificate_authority_data
  vpc_id                                           = module.vpc.vpc_id
  aws_iam_openid_connect_provider_arn              = module.eks.aws_iam_openid_connect_provider_arn
  aws_iam_openid_connect_provider_extract_from_arn = module.eks.aws_iam_openid_connect_provider_extract_from_arn
}

module "argo_cd" {
  #source = "../../module/argo_cd"
  source = "../../module/argo_cd"
  # project            = local.project
  #env                = local.env


  eks_cluster_id                          = module.eks.eks_cluster_id
  eks_cluster_endpoint                    = module.eks.eks_cluster_endpoint
  eks_cluster_certificate_authority_data  = module.eks.eks_cluster_certificate_authority_data
  eks_name                                = module.eks.eks_cluster_name
  alb_controller_ready = module.load_balancer.alb_controller_ready 
}

module "rds" {
  source = "../../module/rds"

  project                    = local.project
  env                        = local.env
  username                   = "pharmaadmin"
  password                   = var.db_password
  vpc_id                     = module.vpc.vpc_id
  private_subnet_ids       = module.vpc.private_subnet_ids
  eks_node_security_group_id = module.eks.node_security_group_id
}

module "secrets_manager" {
  source = "../../module/aws_secrets_manager"

  project     = local.project
  env         = local.env
  db_username = "pharmaadmin"
  db_password = var.db_password
  db_host     = module.rds.db_instance_address
  jwt_secret  = var.jwt_secret
}
