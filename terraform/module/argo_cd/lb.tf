resource "kubernetes_ingress_v1" "argocd" {

  metadata {
    name      = "argocd-ingress"
    namespace = "argocd"

    annotations = {
      "kubernetes.io/ingress.class" =  "alb"
      "alb.ingress.kubernetes.io/scheme" = "internet-facing"
      "alb.ingress.kubernetes.io/target-type" = "ip"
      "alb.ingress.kubernetes.io/listen-ports" =  "[{\"HTTP\":80}]"
      "alb.ingress.kubernetes.io/backend-protocol" =  "HTTP"
      "alb.ingress.kubernetes.io/healthcheck-path" = "/healthz"
      "alb.ingress.kubernetes.io/success-codes" = "200"
    }
  }

  spec {
    rule {
      http {
        path {
          path      = "/"
          path_type = "Prefix"

          backend {
            service {
              name = "argocd-server"

              port {
                number = 80
              }
            }
          }
        }
      }
    }
  }
  depends_on = [
    helm_release.argocd
  ]
}
