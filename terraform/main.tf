terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.30"
    }
  }
}

variable "cluster_host" {
  type = string
}

variable "cluster_ca" {
  type = string
}

variable "client_cert" {
  type = string
}

variable "client_key" {
  type = string
}

provider "kubernetes" {
  host                   = var.cluster_host
  cluster_ca_certificate = base64decode(var.cluster_ca)
  client_certificate     = base64decode(var.client_cert)
  client_key             = base64decode(var.client_key)
  insecure               = true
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
