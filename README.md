# Azure AD Terraform Lab

This lab demonstrates how to provision Azure Active Directory resources using Terraform.
It creates:
- 3 Azure AD groups: `Government`, `Teachers`, and `Doctors`
- 3 explicit Azure AD users
- 50 additional Azure AD users
- group membership assignments for the generated users

## Files
- `main.tf` — Azure AD provider and resource definitions
- `variable.tf` — Terraform variables placeholder
- `output.tf` — Terraform outputs placeholder
- `terraform.tfstate` / `terraform.tfstate.backup` — Terraform state files

## Lab steps
1. Authenticate to Azure and Azure AD.
2. Run `terraform init`.
3. Run `terraform apply` and confirm the deployment.
4. Verify created Azure AD users and groups in the Azure portal or Azure CLI.

## What this lab covers
- Azure AD provider configuration with `azurerm`
- Creating Azure AD groups and users with Terraform
- Using `for_each` to generate multiple user resources
- Assigning users to groups with `azuread_group_member`

## Screenshots
The screenshots below were captured during the lab and are stored in the `screenshots/` folder.

### Screenshot 1: Terraform apply output
![Terraform apply output](screenshots/screenshot-1.png)

### Screenshot 2: Azure AD groups in portal
![Azure AD groups](screenshots/screenshot-2.png)

### Screenshot 3: Azure AD users in portal
![Azure AD users](screenshots/screenshot-3.png)

### Screenshot 4: Azure AD group details
![Azure AD group details](screenshots/screenshot-4.png)

### Screenshot 5: Azure AD user details
![Azure AD user details](screenshots/screenshot-5.png)

## Notes
- The current implementation stores user passwords in plaintext within Terraform configuration for lab/demo purposes only.
- Do not use plaintext passwords in production. Use Azure AD secure mechanisms or managed identities where appropriate.

## How to use
```bash
cd /Users/rjnoord/azure
terraform init
terraform plan
terraform apply
```
