# Firewall Policies
# Import: tofu import unifi_firewall_policy.<name> <uuid>

resource "unifi_firewall_policy" "k8s_control_in" {
  name                 = "k8s-control-in"
  enabled              = true
  index                = 10002
  action_type          = "ALLOW"
  allow_return_traffic = false
  source_zone_id       = "d7d6d2e0-fdd6-4938-94c4-ac75506827cb" # External
  destination_zone_id  = "84b1171d-de3a-4fe2-9630-e59fddeb5238" # Internal
  ip_version           = "IPV6"
  protocol             = "TCP"
  logging_enabled      = false

  destination_filter = jsonencode({
    type = "IP_ADDRESS"
    ipAddressFilter = {
      type                  = "TRAFFIC_MATCHING_LIST"
      matchOpposite         = false
      trafficMatchingListId = "74cd51d7-dcf6-4b1a-98b1-3fec4aecad24"
    }
    portFilter = {
      type                  = "TRAFFIC_MATCHING_LIST"
      matchOpposite         = false
      trafficMatchingListId = "f8843083-d645-485f-a01d-76505b3e51e5"
    }
  })
}
