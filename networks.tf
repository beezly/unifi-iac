# UniFi Networks (VLANs)
# Imported from live controller 2026-03-08
# Import: tofu import unifi_network.<name> <uuid>

resource "unifi_network" "admin" {
  name         = "Admin"
  enabled      = true
  vlan_id      = 1
  ip_subnet    = "192.168.0.0/24"
  dhcp_enabled = true
}

resource "unifi_network" "clients" {
  name         = "Clients"
  enabled      = true
  vlan_id      = 2
  ip_subnet    = "192.168.2.0/24"
  dhcp_enabled = true
}

resource "unifi_network" "iot" {
  name         = "iot"
  enabled      = true
  vlan_id      = 3
  ip_subnet    = "192.168.3.0/24"
  dhcp_enabled = true
}

resource "unifi_network" "cameras" {
  name         = "Cameras"
  enabled      = true
  vlan_id      = 4
  ip_subnet    = "192.168.4.0/24"
  dhcp_enabled = true
}

resource "unifi_network" "infra" {
  name         = "Infra"
  enabled      = true
  vlan_id      = 6
  ip_subnet    = "192.168.6.0/24"
  dhcp_enabled = true
}

resource "unifi_network" "leo" {
  name         = "Leo"
  enabled      = true
  vlan_id      = 101
  ip_subnet    = "192.168.253.0/24"
  dhcp_enabled = true
}

resource "unifi_network" "inter_vlan" {
  name         = "Inter-VLAN routing"
  enabled      = true
  vlan_id      = 4040
  ip_subnet    = "10.255.253.0/24"
  dhcp_enabled = false
}

resource "unifi_network" "isp_stix" {
  name    = "ISP-Stix"
  enabled = true
  vlan_id = 1002
}
