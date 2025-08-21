variable "vpc_name" {
  type = string
}

variable "subnet_iprange" {
  type = string
}

variable "project" { 
    type = string
    description = "The GCP project ID"
    }

variable "region" {
  default = "us-south1"
  description = "value for the region in which resources will be created"
}

variable "zone" {
  default = "us-south1-a"
  description = "The zone in which resources will be created"
}

variable "public_subnet_ip_cidr_range" {
  type    = string
  default = "10.32.1.0/24"
  description = "CIDR range for the public subnet"
}
variable "private_subnet_ip_cidr_range" {
  type    = string
  default = "10.32.11.0/24"
  description = "CIDR range for the private subnet"
}

