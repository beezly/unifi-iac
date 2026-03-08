# Read-only data sources — useful for referencing in other resources

data "unifi_sites" "all" {}

data "unifi_devices" "all" {}

output "sites" {
  description = "All UniFi sites"
  value       = data.unifi_sites.all
}

output "device_names" {
  description = "All adopted device names"
  value       = [for d in data.unifi_devices.all.data : "${d.name} (${d.model})"]
}
