resource "cloudflare_zero_trust_tunnel_cloudflared" "homelab" {
  account_id = local.cloudflare_account_id
  name       = "Homelab"
  config_src = "cloudflare"

  lifecycle {
    prevent_destroy = true
  }
}


locals {
  nginxproxymanager      = "https://192.168.1.126:443"
}

resource "cloudflare_zero_trust_tunnel_cloudflared_config" "homelab" {
  account_id = local.cloudflare_account_id
  tunnel_id  = cloudflare_zero_trust_tunnel_cloudflared.homelab.id

  config = {
    ingress = [
      { 
        hostname = "parac.fyi", 
        service = local.nginxproxymanager 
      },
      {
        hostname       = "plane.parac.fyi"
        service        = local.nginxproxymanager
        origin_request = { origin_server_name = "plane.parac.fyi" }
      },
      {
        hostname       = "nextcloud.parac.fyi"
        service        = local.nginxproxymanager
        origin_request = { 
          origin_server_name = "nextcloud.parac.fyi"
        }
      },
      {
        hostname       = "syncthing.parac.fyi"
        service        = local.nginxproxymanager
        origin_request = { 
          origin_server_name = "syncthing.parac.fyi"
        }
      },
      {
        hostname       = "immich.parac.fyi"
        service        = local.nginxproxymanager
        origin_request = { 
          origin_server_name = "immich.parac.fyi"
        }
      },

      { service = "http_status:404" },
    ]

    warp_routing = { enabled = true }
  }
}
