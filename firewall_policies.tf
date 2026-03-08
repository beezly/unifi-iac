# Firewall Policies — generated from live controller
# Import: bash scripts/import-all.sh

resource "unifi_firewall_policy" "allow_all_traffic" {
  name                 = "Allow All Traffic"
  enabled              = true
  index                = 2147483647
  action_type          = "ALLOW"
  allow_return_traffic = true
  source_zone_id       = "84b1171d-de3a-4fe2-9630-e59fddeb5238"
  destination_zone_id  = "84b1171d-de3a-4fe2-9630-e59fddeb5238"
  ip_version           = "IPV4_AND_IPV6"
  logging_enabled      = false
}

resource "unifi_firewall_policy" "block_invalid_traffic" {
  name                 = "Block Invalid Traffic"
  enabled              = true
  index                = 30000
  action_type          = "BLOCK"
  allow_return_traffic = false
  source_zone_id       = "84b1171d-de3a-4fe2-9630-e59fddeb5238"
  destination_zone_id  = "d7d6d2e0-fdd6-4938-94c4-ac75506827cb"
  ip_version           = "IPV4_AND_IPV6"
  logging_enabled      = false
}

resource "unifi_firewall_policy" "allow_all_traffic_internal_to_external" {
  name                 = "Allow All Traffic"
  enabled              = true
  index                = 2147483647
  action_type          = "ALLOW"
  allow_return_traffic = true
  source_zone_id       = "84b1171d-de3a-4fe2-9630-e59fddeb5238"
  destination_zone_id  = "d7d6d2e0-fdd6-4938-94c4-ac75506827cb"
  ip_version           = "IPV4_AND_IPV6"
  logging_enabled      = false
}

resource "unifi_firewall_policy" "allow_mdns" {
  name                 = "Allow mDNS"
  enabled              = true
  index                = 30000
  action_type          = "ALLOW"
  allow_return_traffic = true
  source_zone_id       = "84b1171d-de3a-4fe2-9630-e59fddeb5238"
  destination_zone_id  = "2fa13110-da40-4e8c-a05d-f768dddf9ae9"
  ip_version           = "IPV4_AND_IPV6"
  protocol             = "UDP"
  logging_enabled      = false
  source_filter        = jsonencode({
    "type": "PORT",
    "portFilter": {
        "type": "PORTS",
        "matchOpposite": false,
        "items": [
            {
                "type": "PORT_NUMBER",
                "value": 5353
            }
        ]
    }
})
  destination_filter   = jsonencode({
    "type": "IP_ADDRESS",
    "ipAddressFilter": {
        "type": "IP_ADDRESSES",
        "matchOpposite": false,
        "items": [
            {
                "type": "IP_ADDRESS",
                "value": "ff02::fb"
            },
            {
                "type": "IP_ADDRESS",
                "value": "224.0.0.251"
            }
        ]
    },
    "portFilter": {
        "type": "PORTS",
        "matchOpposite": false,
        "items": [
            {
                "type": "PORT_NUMBER",
                "value": 5353
            }
        ]
    }
})
}

resource "unifi_firewall_policy" "allow_all_traffic_internal_to_gateway" {
  name                 = "Allow All Traffic"
  enabled              = true
  index                = 2147483647
  action_type          = "ALLOW"
  allow_return_traffic = true
  source_zone_id       = "84b1171d-de3a-4fe2-9630-e59fddeb5238"
  destination_zone_id  = "2fa13110-da40-4e8c-a05d-f768dddf9ae9"
  ip_version           = "IPV4_AND_IPV6"
  logging_enabled      = false
}

resource "unifi_firewall_policy" "allow_all_traffic_internal_to_vpn" {
  name                 = "Allow All Traffic"
  enabled              = true
  index                = 2147483647
  action_type          = "ALLOW"
  allow_return_traffic = true
  source_zone_id       = "84b1171d-de3a-4fe2-9630-e59fddeb5238"
  destination_zone_id  = "c34d0dea-f79d-4ddf-9163-956de249976b"
  ip_version           = "IPV4_AND_IPV6"
  logging_enabled      = false
}

resource "unifi_firewall_policy" "allow_all_traffic_internal_to_hotspot" {
  name                 = "Allow All Traffic"
  enabled              = true
  index                = 2147483647
  action_type          = "ALLOW"
  allow_return_traffic = true
  source_zone_id       = "84b1171d-de3a-4fe2-9630-e59fddeb5238"
  destination_zone_id  = "146843af-c7a8-484a-931a-5443193b8f18"
  ip_version           = "IPV4_AND_IPV6"
  logging_enabled      = false
}

resource "unifi_firewall_policy" "allow_all_traffic_internal_to_dmz" {
  name                 = "Allow All Traffic"
  enabled              = true
  index                = 2147483647
  action_type          = "ALLOW"
  allow_return_traffic = true
  source_zone_id       = "84b1171d-de3a-4fe2-9630-e59fddeb5238"
  destination_zone_id  = "00291a29-6574-4eaa-b11f-8fad14bc6ebe"
  ip_version           = "IPV4_AND_IPV6"
  logging_enabled      = false
}

resource "unifi_firewall_policy" "allow_internal_to_leo" {
  name                 = "Allow Internal to Leo"
  enabled              = true
  index                = 10000
  action_type          = "ALLOW"
  allow_return_traffic = true
  source_zone_id       = "84b1171d-de3a-4fe2-9630-e59fddeb5238"
  destination_zone_id  = "4f521c46-685b-4891-b123-d017a33e7216"
  ip_version           = "IPV4_AND_IPV6"
  logging_enabled      = false
}

resource "unifi_firewall_policy" "block_all_traffic" {
  name                 = "Block All Traffic"
  enabled              = true
  index                = 2147483647
  action_type          = "BLOCK"
  allow_return_traffic = false
  source_zone_id       = "84b1171d-de3a-4fe2-9630-e59fddeb5238"
  destination_zone_id  = "4f521c46-685b-4891-b123-d017a33e7216"
  ip_version           = "IPV4_AND_IPV6"
  logging_enabled      = false
}

resource "unifi_firewall_policy" "allow_icmpv6_forwarding" {
  name                 = "Allow ICMPv6 Forwarding"
  enabled              = true
  index                = 10000
  action_type          = "ALLOW"
  allow_return_traffic = false
  source_zone_id       = "d7d6d2e0-fdd6-4938-94c4-ac75506827cb"
  destination_zone_id  = "84b1171d-de3a-4fe2-9630-e59fddeb5238"
  ip_version           = "IPV6"
  protocol             = "ICMPV6"
  logging_enabled      = false
}

resource "unifi_firewall_policy" "allow_router_to_contact_ntp_server" {
  name                 = "Allow Router to contact NTP server"
  enabled              = true
  index                = 10001
  action_type          = "ALLOW"
  allow_return_traffic = false
  source_zone_id       = "d7d6d2e0-fdd6-4938-94c4-ac75506827cb"
  destination_zone_id  = "84b1171d-de3a-4fe2-9630-e59fddeb5238"
  ip_version           = "IPV6"
  protocol             = "UDP"
  logging_enabled      = false
  source_filter        = jsonencode({
    "type": "IP_ADDRESS",
    "ipAddressFilter": {
        "type": "TRAFFIC_MATCHING_LIST",
        "matchOpposite": false,
        "trafficMatchingListId": "64b8e2dd-a22e-4144-9186-d59d243233a2"
    }
})
  destination_filter   = jsonencode({
    "type": "IP_ADDRESS",
    "ipAddressFilter": {
        "type": "TRAFFIC_MATCHING_LIST",
        "matchOpposite": false,
        "trafficMatchingListId": "5e85fc0f-0f60-4215-8743-de7fc51288fd"
    }
})
}

resource "unifi_firewall_policy" "allow_port_forward_synology_drive_to_nas" {
  name                 = "Allow Port Forward Synology Drive to NAS"
  enabled              = true
  index                = 30000
  action_type          = "ALLOW"
  allow_return_traffic = true
  source_zone_id       = "d7d6d2e0-fdd6-4938-94c4-ac75506827cb"
  destination_zone_id  = "84b1171d-de3a-4fe2-9630-e59fddeb5238"
  ip_version           = "IPV4"
  protocol             = "TCP"
  logging_enabled      = false
  destination_filter   = jsonencode({
    "type": "IP_ADDRESS",
    "ipAddressFilter": {
        "type": "IP_ADDRESSES",
        "matchOpposite": false,
        "items": [
            {
                "type": "IP_ADDRESS",
                "value": "192.168.6.5"
            }
        ]
    },
    "portFilter": {
        "type": "PORTS",
        "matchOpposite": false,
        "items": [
            {
                "type": "PORT_NUMBER",
                "value": 6690
            }
        ]
    }
})
}

resource "unifi_firewall_policy" "allow_port_forward_synology_https" {
  name                 = "Allow Port Forward Synology HTTPS"
  enabled              = true
  index                = 30001
  action_type          = "ALLOW"
  allow_return_traffic = true
  source_zone_id       = "d7d6d2e0-fdd6-4938-94c4-ac75506827cb"
  destination_zone_id  = "84b1171d-de3a-4fe2-9630-e59fddeb5238"
  ip_version           = "IPV4"
  protocol             = "TCP"
  logging_enabled      = false
  destination_filter   = jsonencode({
    "type": "IP_ADDRESS",
    "ipAddressFilter": {
        "type": "IP_ADDRESSES",
        "matchOpposite": false,
        "items": [
            {
                "type": "IP_ADDRESS",
                "value": "192.168.6.5"
            }
        ]
    },
    "portFilter": {
        "type": "PORTS",
        "matchOpposite": false,
        "items": [
            {
                "type": "PORT_NUMBER",
                "value": 5001
            }
        ]
    }
})
}

resource "unifi_firewall_policy" "allow_port_forward_ssh_to_deb" {
  name                 = "Allow Port Forward SSH to deb"
  enabled              = true
  index                = 30002
  action_type          = "ALLOW"
  allow_return_traffic = true
  source_zone_id       = "d7d6d2e0-fdd6-4938-94c4-ac75506827cb"
  destination_zone_id  = "84b1171d-de3a-4fe2-9630-e59fddeb5238"
  ip_version           = "IPV4"
  protocol             = "TCP"
  logging_enabled      = false
  destination_filter   = jsonencode({
    "type": "IP_ADDRESS",
    "ipAddressFilter": {
        "type": "IP_ADDRESSES",
        "matchOpposite": false,
        "items": [
            {
                "type": "IP_ADDRESS",
                "value": "192.168.6.227"
            }
        ]
    },
    "portFilter": {
        "type": "PORTS",
        "matchOpposite": false,
        "items": [
            {
                "type": "PORT_NUMBER",
                "value": 22
            }
        ]
    }
})
}

resource "unifi_firewall_policy" "allow_port_forward_http_to_containers_npm" {
  name                 = "Allow Port Forward HTTP to containers NPM"
  enabled              = true
  index                = 30003
  action_type          = "ALLOW"
  allow_return_traffic = true
  source_zone_id       = "d7d6d2e0-fdd6-4938-94c4-ac75506827cb"
  destination_zone_id  = "84b1171d-de3a-4fe2-9630-e59fddeb5238"
  ip_version           = "IPV4"
  protocol             = "TCP"
  logging_enabled      = false
  destination_filter   = jsonencode({
    "type": "IP_ADDRESS",
    "ipAddressFilter": {
        "type": "IP_ADDRESSES",
        "matchOpposite": false,
        "items": [
            {
                "type": "IP_ADDRESS",
                "value": "192.168.6.32"
            }
        ]
    },
    "portFilter": {
        "type": "PORTS",
        "matchOpposite": false,
        "items": [
            {
                "type": "PORT_NUMBER",
                "value": 80
            }
        ]
    }
})
}

resource "unifi_firewall_policy" "allow_port_forward_https_to_containers_npm" {
  name                 = "Allow Port Forward HTTPS to containers NPM"
  enabled              = true
  index                = 30004
  action_type          = "ALLOW"
  allow_return_traffic = true
  source_zone_id       = "d7d6d2e0-fdd6-4938-94c4-ac75506827cb"
  destination_zone_id  = "84b1171d-de3a-4fe2-9630-e59fddeb5238"
  ip_version           = "IPV4"
  logging_enabled      = false
  destination_filter   = jsonencode({
    "type": "IP_ADDRESS",
    "ipAddressFilter": {
        "type": "IP_ADDRESSES",
        "matchOpposite": false,
        "items": [
            {
                "type": "IP_ADDRESS",
                "value": "192.168.6.32"
            }
        ]
    },
    "portFilter": {
        "type": "PORTS",
        "matchOpposite": false,
        "items": [
            {
                "type": "PORT_NUMBER",
                "value": 443
            }
        ]
    }
})
}

resource "unifi_firewall_policy" "allow_port_forward_proxy" {
  name                 = "Allow Port Forward Proxy"
  enabled              = true
  index                = 30005
  action_type          = "ALLOW"
  allow_return_traffic = true
  source_zone_id       = "d7d6d2e0-fdd6-4938-94c4-ac75506827cb"
  destination_zone_id  = "84b1171d-de3a-4fe2-9630-e59fddeb5238"
  ip_version           = "IPV4"
  protocol             = "TCP"
  logging_enabled      = false
  destination_filter   = jsonencode({
    "type": "IP_ADDRESS",
    "ipAddressFilter": {
        "type": "IP_ADDRESSES",
        "matchOpposite": false,
        "items": [
            {
                "type": "IP_ADDRESS",
                "value": "192.168.6.32"
            }
        ]
    },
    "portFilter": {
        "type": "PORTS",
        "matchOpposite": false,
        "items": [
            {
                "type": "PORT_NUMBER",
                "value": 3128
            }
        ]
    }
})
}

resource "unifi_firewall_policy" "allow_return_traffic" {
  name                 = "Allow Return Traffic"
  enabled              = true
  index                = 30007
  action_type          = "ALLOW"
  allow_return_traffic = true
  source_zone_id       = "d7d6d2e0-fdd6-4938-94c4-ac75506827cb"
  destination_zone_id  = "84b1171d-de3a-4fe2-9630-e59fddeb5238"
  ip_version           = "IPV4_AND_IPV6"
  logging_enabled      = false
}

resource "unifi_firewall_policy" "block_invalid_traffic_external_to_internal" {
  name                 = "Block Invalid Traffic"
  enabled              = true
  index                = 30008
  action_type          = "BLOCK"
  allow_return_traffic = false
  source_zone_id       = "d7d6d2e0-fdd6-4938-94c4-ac75506827cb"
  destination_zone_id  = "84b1171d-de3a-4fe2-9630-e59fddeb5238"
  ip_version           = "IPV4_AND_IPV6"
  logging_enabled      = false
}

resource "unifi_firewall_policy" "block_all_traffic_external_to_internal" {
  name                 = "Block All Traffic"
  enabled              = true
  index                = 2147483647
  action_type          = "BLOCK"
  allow_return_traffic = false
  source_zone_id       = "d7d6d2e0-fdd6-4938-94c4-ac75506827cb"
  destination_zone_id  = "84b1171d-de3a-4fe2-9630-e59fddeb5238"
  ip_version           = "IPV4_AND_IPV6"
  logging_enabled      = false
}

resource "unifi_firewall_policy" "allow_icmpv6_forwarding_external_to_external" {
  name                 = "Allow ICMPv6 Forwarding"
  enabled              = true
  index                = 10000
  action_type          = "ALLOW"
  allow_return_traffic = false
  source_zone_id       = "d7d6d2e0-fdd6-4938-94c4-ac75506827cb"
  destination_zone_id  = "d7d6d2e0-fdd6-4938-94c4-ac75506827cb"
  ip_version           = "IPV6"
  protocol             = "ICMPV6"
  logging_enabled      = false
}

resource "unifi_firewall_policy" "allow_router_to_contact_ntp_server_external_to_external" {
  name                 = "Allow Router to contact NTP server"
  enabled              = true
  index                = 10001
  action_type          = "ALLOW"
  allow_return_traffic = false
  source_zone_id       = "d7d6d2e0-fdd6-4938-94c4-ac75506827cb"
  destination_zone_id  = "d7d6d2e0-fdd6-4938-94c4-ac75506827cb"
  ip_version           = "IPV6"
  protocol             = "UDP"
  logging_enabled      = false
  source_filter        = jsonencode({
    "type": "IP_ADDRESS",
    "ipAddressFilter": {
        "type": "TRAFFIC_MATCHING_LIST",
        "matchOpposite": false,
        "trafficMatchingListId": "64b8e2dd-a22e-4144-9186-d59d243233a2"
    }
})
  destination_filter   = jsonencode({
    "type": "IP_ADDRESS",
    "ipAddressFilter": {
        "type": "TRAFFIC_MATCHING_LIST",
        "matchOpposite": false,
        "trafficMatchingListId": "5e85fc0f-0f60-4215-8743-de7fc51288fd"
    }
})
}

resource "unifi_firewall_policy" "k8s_control_in_external_to_external" {
  name                 = "k8s-control-in"
  enabled              = true
  index                = 10002
  action_type          = "ALLOW"
  allow_return_traffic = false
  source_zone_id       = "d7d6d2e0-fdd6-4938-94c4-ac75506827cb"
  destination_zone_id  = "d7d6d2e0-fdd6-4938-94c4-ac75506827cb"
  ip_version           = "IPV6"
  protocol             = "TCP"
  logging_enabled      = false
  destination_filter   = jsonencode({
    "type": "IP_ADDRESS",
    "ipAddressFilter": {
        "type": "TRAFFIC_MATCHING_LIST",
        "matchOpposite": false,
        "trafficMatchingListId": "74cd51d7-dcf6-4b1a-98b1-3fec4aecad24"
    },
    "portFilter": {
        "type": "TRAFFIC_MATCHING_LIST",
        "matchOpposite": false,
        "trafficMatchingListId": "f8843083-d645-485f-a01d-76505b3e51e5"
    }
})
}
