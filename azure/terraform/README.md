# Azure Onboarding Module

This Terraform module automates the Azure onboarding process for Ternary. It implements the steps described in our knowledge base for Azure integration.

## Usage

See [this example](../../examples/azure.tf) for how to use this module in your Terraform configuration.

## Features

- Creates necessary Azure resources for Ternary integration
- Sets up billing exports and required permissions
- Configures storage accounts and application registrations
- Optionally grants the Microsoft Graph permissions that read who holds your Microsoft 365 Copilot licenses (`grant_microsoft_365_copilot_license_read`, see [../m365-copilot](../m365-copilot/README.md))

## Future Enhancements

- Automatic backfilling of billing exports for the maximum available time period when creating new exports
