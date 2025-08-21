resource "google_compute_network" "custom_vpc" {
  name                    = "my-vpc-network"
  auto_create_subnetworks = false #false to create a custom VPC
}

resource "google_compute_subnetwork" "private_subnet" {
  name          = "my-private-subnetwork"
  network       = google_compute_network.net.id
  ip_cidr_range = "10.32.11.0/24"
  region        = "us-central1"
}

    resource "google_compute_subnetwork" "public_subnet" {
      name          = "my-public-subnet"
      ip_cidr_range = "10.0.1.0/24"
      network       = google_compute_network.custom_vpc.self_link
      region        = "your-preferred-region"
    }

    resource "google_compute_subnetwork" "private_subnet" {
      name                   = "my-private-subnet"
      ip_cidr_range          = "10.0.2.0/24"
      network                = google_compute_network.custom_vpc.self_link
      region                 = "your-preferred-region"
      private_ip_google_access = true # Enable Private Google Access if needed
    }