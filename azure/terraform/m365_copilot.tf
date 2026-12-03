# Optional: Microsoft 365 Copilot license access, the same grant the standalone
# azure/m365-copilot module makes, on the app registration created above.
module "m365_copilot" {
  count  = var.grant_microsoft_365_copilot_license_read ? 1 : 0
  source = "../m365-copilot"

  app_id = azuread_application_registration.ternary.client_id

  depends_on = [azuread_service_principal.ternary]
}
