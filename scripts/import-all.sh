#!/usr/bin/env bash
set -e
cd "$(dirname "$0")/.."

echo 'Importing firewall zones...'
tofu import -var-file=terraform.tfvars unifi_firewall_zone.internal 84b1171d-de3a-4fe2-9630-e59fddeb5238
tofu import -var-file=terraform.tfvars unifi_firewall_zone.vpn c34d0dea-f79d-4ddf-9163-956de249976b
tofu import -var-file=terraform.tfvars unifi_firewall_zone.external d7d6d2e0-fdd6-4938-94c4-ac75506827cb
tofu import -var-file=terraform.tfvars unifi_firewall_zone.dmz 00291a29-6574-4eaa-b11f-8fad14bc6ebe
tofu import -var-file=terraform.tfvars unifi_firewall_zone.hotspot 146843af-c7a8-484a-931a-5443193b8f18
tofu import -var-file=terraform.tfvars unifi_firewall_zone.gateway 2fa13110-da40-4e8c-a05d-f768dddf9ae9
tofu import -var-file=terraform.tfvars unifi_firewall_zone.leo 4f521c46-685b-4891-b123-d017a33e7216

echo 'Importing firewall policies...'
tofu import -var-file=terraform.tfvars 'unifi_firewall_policy.allow_all_traffic' 701d781e-7366-4b39-9917-77442a318a6e
tofu import -var-file=terraform.tfvars 'unifi_firewall_policy.block_invalid_traffic' 8e26968e-dc22-4115-beac-f125cac1c322
tofu import -var-file=terraform.tfvars 'unifi_firewall_policy.allow_all_traffic_internal_to_external' 5888c949-d5ca-4880-97e5-47b4fea87c33
tofu import -var-file=terraform.tfvars 'unifi_firewall_policy.allow_mdns' 0b46daeb-1638-4ed7-a650-cadf6655203b
tofu import -var-file=terraform.tfvars 'unifi_firewall_policy.allow_all_traffic_internal_to_gateway' 4130b39e-9a35-4182-91c0-917e3fad447d
tofu import -var-file=terraform.tfvars 'unifi_firewall_policy.allow_all_traffic_internal_to_vpn' b1c1c2c2-eb41-48eb-b21d-dd34d9b3f7df
tofu import -var-file=terraform.tfvars 'unifi_firewall_policy.allow_all_traffic_internal_to_hotspot' 6e67195c-3306-41cf-b3df-22e9b2f025a0
tofu import -var-file=terraform.tfvars 'unifi_firewall_policy.allow_all_traffic_internal_to_dmz' a66a6db7-0037-4119-99b2-4eaadeaf5b58
tofu import -var-file=terraform.tfvars 'unifi_firewall_policy.allow_internal_to_leo' 67365b64-3a81-4ef5-a4b8-5c29318b2afb
tofu import -var-file=terraform.tfvars 'unifi_firewall_policy.block_all_traffic' 6f44bcd7-cbbc-4b8b-8469-8fcb49230ec7
tofu import -var-file=terraform.tfvars 'unifi_firewall_policy.allow_icmpv6_forwarding' 1f2f028b-d452-47d2-8109-a9d8c57ba665
tofu import -var-file=terraform.tfvars 'unifi_firewall_policy.allow_router_to_contact_ntp_server' 946780a2-278b-4471-b3de-1a52f786d662
# already imported: unifi_firewall_policy.k8s_control_in (53d71e28-0a68-434a-bad6-dd84afacdc5c)
tofu import -var-file=terraform.tfvars 'unifi_firewall_policy.allow_port_forward_synology_drive_to_nas' 60f2d52b-a888-4942-8057-436ab7e4e5f7
tofu import -var-file=terraform.tfvars 'unifi_firewall_policy.allow_port_forward_synology_https' f9bf857b-64b1-4588-ab1e-efe409775aab
tofu import -var-file=terraform.tfvars 'unifi_firewall_policy.allow_port_forward_ssh_to_deb' dd85264e-f8fd-44f5-9726-f23edad7624b
tofu import -var-file=terraform.tfvars 'unifi_firewall_policy.allow_port_forward_http_to_containers_npm' 8e4c7d05-170a-47a4-8459-24f6eb9447eb
tofu import -var-file=terraform.tfvars 'unifi_firewall_policy.allow_port_forward_https_to_containers_npm' 0ab9e49b-f7bf-428f-8604-110a3371848a
tofu import -var-file=terraform.tfvars 'unifi_firewall_policy.allow_port_forward_proxy' 81e1fb30-d3ad-4fca-bac4-81c703fbfc23
tofu import -var-file=terraform.tfvars 'unifi_firewall_policy.allow_return_traffic' d274f38b-b2fd-4c01-995d-b30ac9964d7a
tofu import -var-file=terraform.tfvars 'unifi_firewall_policy.block_invalid_traffic_external_to_internal' f571d286-912c-4964-9be0-19b30f371ae1
tofu import -var-file=terraform.tfvars 'unifi_firewall_policy.block_all_traffic_external_to_internal' 0e994985-7844-4bfc-bb0c-dc6a1a1f27e0
tofu import -var-file=terraform.tfvars 'unifi_firewall_policy.allow_icmpv6_forwarding_external_to_external' 731e4c68-cb97-4d1a-94ea-529cfef0583e
tofu import -var-file=terraform.tfvars 'unifi_firewall_policy.allow_router_to_contact_ntp_server_external_to_external' 9503fe7e-e6bc-4929-b5dc-8ae700906966
tofu import -var-file=terraform.tfvars 'unifi_firewall_policy.k8s_control_in_external_to_external' 2a8b728f-e614-42b9-a73d-5f504bfd4635
