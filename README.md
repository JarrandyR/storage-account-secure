# storage_accounts_secure (Azure)

A security-first Terraform module that provisions an Azure Storage Account with safe defaults (TLS 1.2, HTTPS-only, and public nested items disabled). Includes a working example to validate wiring without requiring production deployment.

---

## What this module creates

- **Azure Storage Account** (`azurerm_storage_account`) with:
  - **TLS 1.2** minimum
  - **HTTPS-only** traffic
  - **No public nested items** (prevents accidental public blob exposure)
  - Optional: diagnostic settings to Log Analytics
  - Optional: private endpoint support (advanced)

> Tip: For cost-free learning, use `terraform plan` only. No `apply` required.

---

## Security defaults (opinionated)

These defaults are intentionally enforced:

- `min_tls_version = "TLS1_2"`
- `https_traffic_only_enabled = true`
- `allow_nested_items_to_be_public = false`

---

## Usage

### Basic example

```hcl
provider "azurerm" {
  features {}

  # Recommended: explicit subscription in dev/test to avoid ambiguity
  subscription_id = "<YOUR_SUBSCRIPTION_ID>"

  # Recommended for restricted tenants: do not auto-register providers
  resource_provider_registrations = "none"
}

resource "azurerm_resource_group" "rg" {
  name     = "rg-iac-example"
  location = "eastus"
}

module "storage" {
  source              = "../../"
  name                = "st<unique-name-here>"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location

  tags = {
    owner = "you"
    env   = "dev"
  }
}
Inputs
Name	Type	Default	Description
name	string	n/a	Storage account name (3-24 chars, lowercase letters + numbers, globally unique)
resource_group_name	string	n/a	Target resource group
location	string	n/a	Azure region (e.g., eastus)
account_tier	string	"Standard"	Storage tier (Standard or Premium)
replication_type	string	"LRS"	Replication (LRS, ZRS, GRS, GZRS, RAGRS, RAGZRS)
tags	map(string)	{}	Common tags
log_analytics_workspace_id	string	null	If set, enables diagnostics to this workspace
enable_private_endpoint	bool	false	If true, enables private endpoint workflow (advanced)
private_endpoint_subnet_id	string	null	Subnet ID for private endpoint
private_dns_zone_id_blob	string	null	Private DNS Zone ID for privatelink.blob.core.windows.net

Outputs
Name	Description
id	Storage account resource ID
name	Storage account name
primary_blob_endpoint	Blob endpoint URL

Development workflow (plan-only, free)
From the example folder:

bash
Copy code
cd examples/basic
terraform init
terraform fmt -recursive
terraform validate
terraform plan
If terraform plan cannot determine your subscription, set subscription_id in the provider block.
If provider registration is blocked in your tenant, set resource_provider_registrations = "none".

Notes / Common pitfalls
Storage account names must be globally unique.

Do not commit .terraform/ folders or state files.

Treat provider deprecation warnings as “future breaks” and fix early.

License
MIT (or your preferred license)

yaml
Copy code

This README will look **sharp** on GitHub and reads like a real module repo.

---

# 4() Keep it free: “plan-only” guardrail

To make sure you never accidentally apply, you can add a simple habit:

When you’re done testing:
```powershell
terraform destroy -auto-approve
…but since you never ran apply, there’s nothing to destroy (so you’re safe).

If you want an extra safety net, we can add a local rule:

a script that blocks apply unless you pass a special flag
(teams do this sometimes)