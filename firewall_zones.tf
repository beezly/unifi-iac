# Firewall Zones — generated from live controller
# Import: bash scripts/import-all.sh

resource "unifi_firewall_zone" "internal" {
  name        = "Internal"
  network_ids = [
    "e2a2c3dc-6e36-4f9d-adba-30a02bd17803",
    "e496af65-186d-4634-b9b6-cd749b2b107e",
    "3bdfdcfd-4dfe-4c7e-a145-a14e21e1505c",
    "ebe4452d-2595-4b92-9b2a-18f3817d7a4e",
    "72c7511f-27a5-41fa-a62e-a1dc23d8ae23",
  ]
}

resource "unifi_firewall_zone" "vpn" {
  name        = "Vpn"
  network_ids = [
    "29999fb6-de6e-4761-8bfc-42e2fc713990",
    "8acd1068-97d3-45c8-ae2b-b348ac5a1b5b",
  ]
}

resource "unifi_firewall_zone" "external" {
  name        = "External"
  network_ids = [
    "e2d2f810-17a6-4074-be84-2b2fc7286801",
    "b2022039-9907-4905-b2b2-3e2c52baf153",
  ]
}

resource "unifi_firewall_zone" "dmz" {
  name        = "Dmz"
  network_ids = []
}

resource "unifi_firewall_zone" "hotspot" {
  name        = "Hotspot"
  network_ids = []
}

resource "unifi_firewall_zone" "gateway" {
  name        = "Gateway"
  network_ids = []
}

resource "unifi_firewall_zone" "leo" {
  name        = "Leo"
  network_ids = [
    "6d2ebe8e-8715-453d-a460-47748c608502",
  ]
}
