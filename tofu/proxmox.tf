resource "nginxproxymanager_proxy_host" "proxmox" {
  domain_names = ["proxmox.parac.fyi"]

  forward_scheme = "https"
  forward_host   = "192.168.1.42"
  forward_port   = 8006

  caching_enabled         = true
  allow_websocket_upgrade = true
  block_exploits          = true


  # certificate_id  = nginxproxymanager_certificate_letsencrypt.wildcard.id
  certificate_id  = 41
  ssl_forced      = true
  hsts_enabled    = false
  hsts_subdomains = false
  http2_support   = true
}
