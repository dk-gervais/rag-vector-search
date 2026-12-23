module "litellm" {
  source  = "intersystems/litellm"
  version = "1.0.9"
  variables = {
    "network_id" = "main"
  }
}
