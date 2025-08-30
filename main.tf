terraform {
  backend "gcs" {
    bucket = "my-terra-state-bucket"       # Имя вашего bucket в GCS
    prefix = "terraform/state"        # Путь внутри bucket для хранения состояния
  }
}

provider "google" {
  project = var.GOOGLE_PROJECT
  region  = var.GOOGLE_REGION
}

module "gke_cluster" {
  source         = "github.com/andreysvirid/test-tf-google-gke-cluster"
  GOOGLE_REGION  = var.GOOGLE_REGION
  GOOGLE_PROJECT = var.GOOGLE_PROJECT
  GKE_NUM_NODES  = var.GKE_NUM_NODES
}

resource "google_container_cluster" "this" {
  name     = "example-cluster"
  location = var.GOOGLE_REGION

  node_config {
    machine_type = "n1-standard-1"
    disk_type    = "pd-standard"
    disk_size_gb = 50
  }

  initial_node_count = var.GKE_NUM_NODES

  # Отключаем защиту от удаления
  deletion_protection = false
}