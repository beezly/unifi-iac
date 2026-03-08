terraform {
  required_providers {
    unifi = {
      source  = "beezly/unifi"
      version = "0.0.1"
    }
  }
}

provider "unifi" {
  api_key        = var.unifi_api_key
  api_url        = var.unifi_api_url
  site_id        = var.unifi_site_id
  allow_insecure = true
}
