terraform {
  required_providers {
    google = {
      source = "hashicorp/google"
    }
  }
}

resource "google_compute_network" "vpc_network" {
  name                    = var.vpc_name
  auto_create_subnetworks = false
  project = var.project
}

resource  "google_compute_subnetwork" "public_subnet" {
  name          = "my-public-subnet"
  ip_cidr_range = var.public_subnet_ip_cidr_range
  network       = google_compute_network.vpc_network.self_link
  region        = var.region
}

resource "google_compute_subnetwork" "private_subnet" {
  name                   = "my-private-subnet"
  ip_cidr_range          = var.private_subnet_ip_cidr_range
  network                = google_compute_network.vpc_network.self_link
  region                 = var.region
  private_ip_google_access = true # Enable Private Google Access if needed
}