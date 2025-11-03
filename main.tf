terraform {
  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

# Generate a random string to simulate a public IP
resource "random_string" "public_ip" {
  length  = 15
  special = false
  upper   = false
}

# Define output for the public IP
output "public_ip_address" {
  value = random_string.public_ip.result
  description = "Simulated public IP address"
}