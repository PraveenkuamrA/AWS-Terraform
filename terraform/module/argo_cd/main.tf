data "aws_eks_cluster_auth" "main" {
 name = var.eks_name
}

resource "helm_release" "argocd" {

 name       = "argocd"
 repository = "https://argoproj.github.io/argo-helm"
 chart      = "argo-cd"
 version    = "9.5.3"

 namespace = "argocd"

 create_namespace = true

 set {
    name  = "server.service.type"
    value = "ClusterIP"
  }

 set {
  name  = "configs.params.server\\.insecure"
  value = "true"
 }
}


data "kubernetes_service" "argocd_server" {
 metadata {
   name      = "argocd-server"
   namespace = helm_release.argocd.namespace
 }
}
