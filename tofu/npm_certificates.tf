# Get a 400 Bad Request. See: https://github.com/Sander0542/terraform-provider-nginxproxymanager/issues/240
# resource "nginxproxymanager_certificate_letsencrypt" "wildcard" {
#   domain_names      = ["*.parac.fyi"]
#   letsencrypt_email = "homelab@parac.fyi"
#   letsencrypt_agree = true
#
#   dns_challenge            = true
#   dns_provider             = "cloudflare"
#   dns_provider_credentials = "dns_cloudflare_api_token=${data.bitwarden-secrets_secret.npm_dns_token.key}"
# }
