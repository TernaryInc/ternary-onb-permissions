# Grant Microsoft 365 Copilot license access to an existing Ternary app registration.
module "ternary_m365_copilot" {
  source = "github.com/TernaryInc/ternary-onb-permissions//azure/m365-copilot?ref=master"

  app_id = "MY_TERNARY_APP_ID"
}

output "ternary_graph_permissions" { value = module.ternary_m365_copilot.granted_graph_permissions }

provider "azuread" {
  tenant_id = "my-active-directory-tenant-id"
}
