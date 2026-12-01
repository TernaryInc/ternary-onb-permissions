# Grants the Ternary app two Microsoft Graph application permissions, which Ternary
# uses to split Microsoft 365 Copilot license cost per license holder:
#
# - User.Read.All: GET /users, filtered by Copilot license, for each holder's id,
#   user principal name, email address and assigned licenses.
# - LicenseAssignment.Read.All: GET /subscribedSkus, for which Copilot SKU ids the
#   directory holds. Optional: without it, Ternary uses the known Copilot SKU ids.
#
# Both are read-only and tenant-level, and neither reads mailboxes, files,
# calendars or prices.
#
# Assigning an app role on the Microsoft Graph service principal IS the admin
# consent for an application permission, so no separate consent step follows.
# The caller must be a Global Administrator or Privileged Role Administrator.

data "azuread_application_published_app_ids" "well_known" {}

data "azuread_service_principal" "microsoft_graph" {
  client_id = data.azuread_application_published_app_ids.well_known.result["MicrosoftGraph"]
}

data "azuread_service_principal" "ternary" {
  client_id = var.app_id
}

locals {
  graph_permissions = toset([
    "LicenseAssignment.Read.All", # GET /subscribedSkus: which Copilot SKU ids the directory holds
    "User.Read.All",              # GET /users filtered by Copilot license: who holds each one
  ])
}

resource "azuread_app_role_assignment" "ternary_graph" {
  for_each = local.graph_permissions

  app_role_id         = data.azuread_service_principal.microsoft_graph.app_role_ids[each.key]
  principal_object_id = data.azuread_service_principal.ternary.object_id
  resource_object_id  = data.azuread_service_principal.microsoft_graph.object_id
}
