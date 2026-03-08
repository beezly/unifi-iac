# Traffic Matching Lists

resource "unifi_traffic_matching_list" "allow_identity_sync_service_connection_9543" {
  name  = "Allow Identity Sync Service Connection-9543"
  type  = "PORTS"
  items = [
    "9543",
  ]
}

resource "unifi_traffic_matching_list" "k8s_control_ports" {
  name  = "k8s-control-ports"
  type  = "PORTS"
  items = [
    "6443",
  ]
}

resource "unifi_traffic_matching_list" "local_ntp_server" {
  name  = "Local NTP server"
  type  = "IPV6_ADDRESSES"
  items = [
    "2001:8b0:49b:100::123",
  ]
}

resource "unifi_traffic_matching_list" "router_v6_local" {
  name  = "Router v6 local"
  type  = "IPV6_ADDRESSES"
  items = [
    "2001:8b0:49b:200::/64",
  ]
}

resource "unifi_traffic_matching_list" "k8s_control_in" {
  name  = "k8s-control-in"
  type  = "IPV6_ADDRESSES"
  items = [
    "2001:8b0:49b:105::1c4",
    "2001:8b0:49b:105::2bb",
    "2001:8b0:49b:105::3f5",
  ]
}
