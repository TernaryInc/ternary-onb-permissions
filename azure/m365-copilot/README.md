# Microsoft 365 Copilot license access

This module grants the Ternary app registration two Microsoft Graph permissions.
Ternary uses them to split your Microsoft 365 Copilot license cost per license holder:

| Permission | Type | What Ternary reads with it |
|---|---|---|
| `User.Read.All` | Application | `GET /users`, filtered by Copilot license: each holder's id, user principal name, email address and assigned licenses |
| `LicenseAssignment.Read.All` | Application | `GET /subscribedSkus`: which Copilot SKU ids your directory holds. Optional: without it, Ternary uses the known Copilot SKU ids |

Both are read-only and tenant-level. `User.Read.All` can read every user's profile;
Ternary asks only for the users who hold a Copilot license, and only the fields above.
Neither permission reads mailboxes, files, calendars or prices. Both require admin
consent, and assigning them here is the consent. Run it as a Global Administrator or
Privileged Role Administrator.

It works with or without the Azure billing resources:

- With the `azure/terraform` module: set `grant_microsoft_365_copilot_license_read = true`
  there and skip this module.
- Without it: point this module at the app registration Ternary already uses in
  your tenant. See [the example](../../examples/azure_m365-copilot.tf).
