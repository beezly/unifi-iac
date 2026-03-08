variable "unifi_api_key" {
  description = "UniFi Integration API key"
  sensitive   = true
}

variable "unifi_api_url" {
  description = "UniFi controller URL"
  default     = "https://192.168.0.1"
}

variable "unifi_site_id" {
  description = "UniFi site UUID"
  default     = "88f7af54-98f8-306a-a1c7-c9349722b1f6"
}

variable "wifi_passphrases" {
  description = "Map of SSID slug -> passphrase"
  type        = map(string)
  sensitive   = true
}

variable "wifi_psk_passphrases" {
  description = "Map of multi-PSK key identifier -> passphrase"
  type        = map(string)
  sensitive   = true
  default     = {}
}
