terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.30"
    }
  }
}

provider "kubernetes" {
  config_path = "~/.kube/config"
}

variable "task_id" {
  type    = string
  default = "tf-sandbox-99"
}

resource "kubernetes_namespace" "ephemeral_sandbox" {
  metadata {
    name = "sandbox-${var.task_id}"
    labels = {
      managed-by = "terraform"
      purpose    = "ai-agent-isolation"
    }
  }
}

resource "kubernetes_resource_quota" "sandbox_quota" {
  metadata {
    name      = "sandbox-quota"
    namespace = kubernetes_namespace.ephemeral_sandbox.metadata[0].name
  }
  spec {
    hard = {
      "requests.cpu"    = "1"
      "requests.memory" = "512Mi"
      "limits.cpu"      = "2"
      "limits.memory"   = "1Gi"
      "pods"            = "3"
    }
  }
}
