# data "bitwarden-secrets_secret" "r2_access_key_id" {
#   id = "148e5375-ead2-4e57-858f-b52c017dc0e9"
# }
# data "bitwarden-secrets_secret" "r2_secret_access_key" {
#   id = "cd96528e-e166-46b7-b651-b52c017ddb61"
# }
# data "bitwarden-secrets_secret" "npm_dns_token" {
#   id = "eaf5dd50-1d0f-4324-9792-b52c014ddcbd"
# }

data "bitwarden-secrets_secret" "cloudflare_api_token" {
  id = "dafc7464-12d4-42bd-a911-b52c014d9da0"
}
data "bitwarden-secrets_secret" "nginxproxymanager_password" {
  id = "d6d398dd-9b4f-4931-a90d-b52c014d8357"
}
data "bitwarden-secrets_secret" "proxmox_api_token" {
  id = "97b08da8-1ffd-40b7-b424-b52c014d3434"
}
