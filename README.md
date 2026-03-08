# UniFi IaC — Upper Prospect

OpenTofu config for Upper Prospect UniFi Network, managed via [terraform-provider-unifi-ng](https://github.com/beezly/terraform-provider-unifi-ng).

## What's managed here

| File | Contents |
|---|---|
| `networks.tf` | 8 VLANs (Admin, Clients, IoT, Cameras, Infra, Leo, Inter-VLAN, ISP-Stix) |
| `firewall_zones.tf` | 7 firewall zones |
| `firewall_policies.tf` + `firewall.tf` | 25 firewall policies |
| `traffic_matching_lists.tf` | 5 TMLs (k8s control, NTP, identity sync) |
| `wifi.tf` | 3 SSIDs (UpperProspect, UpperProspect-IoT multi-PSK, UpperProspect-IoT-2.4) |

## What's NOT managed here

| Resource | Reason |
|---|---|
| DNS policies | Managed by a separate script — do not import or apply |
| ACL rules | None configured |

## Provider

Uses the local dev binary. Set up the dev override in `~/.terraformrc`:

```hcl
provider_installation {
  dev_overrides {
    "beezly/unifi" = "/home/andy/clawd/infra/terraform-provider-unifi"
  }
  direct {}
}
```

## Sensitive values

Passphrases and API key live in `terraform.tfvars` (gitignored). Copy `terraform.tfvars.example` and fill in.

## Import all (fresh state)

```bash
bash scripts/import-all.sh
```
