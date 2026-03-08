# WiFi Broadcasts (SSIDs) — generated from live controller
# Passphrases: set via wifi_passphrases / wifi_psk_passphrases in terraform.tfvars (gitignored)

resource "unifi_wifi_broadcast" "upperprospect" {
  name                 = "UpperProspect"
  type                 = "STANDARD"
  enabled              = true
  network_id           = "e496af65-186d-4634-b9b6-cd749b2b107e"
  security_type        = "WPA3_PERSONAL"
  passphrase           = var.wifi_passphrases["upperprospect"]
  hide_name            = false
  client_isolation     = false
  multicast_to_unicast = true
  band_steering        = true
  fast_roaming         = true
  frequencies_ghz      = ["2.4", "6", "5"]
}

resource "unifi_wifi_broadcast" "upperprospect_iot" {
  name                 = "UpperProspect-IoT"
  type                 = "STANDARD"
  enabled              = true
  security_type        = "WPA2_PERSONAL"
  preshared_keys = [
    {
      network_id = "3bdfdcfd-4dfe-4c7e-a145-a14e21e1505c"
      passphrase = var.wifi_psk_passphrases["upperprospect_iot_psk_0"]
    },
    {
      network_id = "ebe4452d-2595-4b92-9b2a-18f3817d7a4e"
      passphrase = var.wifi_psk_passphrases["upperprospect_iot_psk_1"]
    },
  ]
  hide_name            = false
  client_isolation     = false
  multicast_to_unicast = false
  band_steering        = false
  fast_roaming         = true
  frequencies_ghz      = ["2.4", "5"]
}

resource "unifi_wifi_broadcast" "upperprospect_iot_2_4" {
  name                 = "UpperProspect-IoT-2.4"
  type                 = "IOT_OPTIMIZED"
  enabled              = true
  network_id           = "3bdfdcfd-4dfe-4c7e-a145-a14e21e1505c"
  security_type        = "WPA2_PERSONAL"
  passphrase           = var.wifi_passphrases["upperprospect_iot_2_4"]
  hide_name            = false
  client_isolation     = false
  multicast_to_unicast = false
}
