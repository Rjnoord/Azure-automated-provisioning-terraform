# Azure AD Terraform Lab

A step-by-step guide to build an Azure Active Directory lab using Terraform.

## Overview
This lab deploys:
- 3 Azure AD groups: `Government`, `Teachers`, and `Doctors`
- 3 explicit Azure AD users
- 50 generated Azure AD users
- group membership assignments for all generated users

## Prerequisites
1. Azure CLI installed and configured.
2. Terraform installed.
3. An Azure subscription with permission to manage Azure AD resources.
4. This repository cloned locally.

## Step 1: Prepare your local environment
```bash
cd /Users/rjnoord/azure
```

### Step 1.1: Authenticate with Azure
```bash
az login
```

If you need to enable Azure AD permissions for the Terraform provider, sign in using a user with Global Administrator or User Administrator privileges.

### Step 1.2: Confirm your subscription
```bash
az account show
```

If you need to switch subscriptions:
```bash
az account set --subscription "<subscription-name-or-id>"
```

## Step 2: Initialize Terraform
```bash
terraform init
```

This downloads the required provider plugins and prepares the working directory.

## Step 3: Review the configuration
Open `main.tf` and confirm the resources match your lab requirements:
- `provider "azurerm"` with `features {}`
- `azuread_group` resources for the three groups
- `azuread_user` resources for explicit and generated users
- `azuread_group_member` resources to assign users to groups

## Step 4: Generate the execution plan
```bash
terraform plan -out=tfplan
```

Review the plan output and confirm Terraform will create the expected resources.

## Step 5: Apply the Terraform plan
```bash
terraform apply "tfplan"
```

When prompted, type `yes` to approve the changes.

## Step 6: Verify deployment
### Option A: Azure CLI
List groups:
```bash
az ad group list --query "[].displayName"
```

List a sample user:
```bash
az ad user show --id user1@robertnoord500gmail716.onmicrosoft.com
```

### Option B: Azure Portal
1. Open the Azure Portal.
2. Navigate to Azure Active Directory.
3. Confirm groups `Government`, `Teachers`, and `Doctors` exist.
4. Open the Users blade and verify the generated user accounts.

## Step 7: Clean up
When you are finished with the lab, destroy the resources:
```bash
terraform destroy
```

## Important notes
- The current lab uses plaintext passwords inside Terraform for demonstration only.
- In production, use secure password management and avoid hard-coded credentials.
- The `terraform.tfstate` files store sensitive state data and are excluded by `.gitignore`.

## Lab file summary
- `main.tf` — infrastructure definition for Azure AD groups, users, and group memberships
- `variable.tf` — placeholder file for Terraform variables
- `output.tf` — placeholder file for Terraform outputs
- `.gitignore` — ignores Terraform local state and editor artifacts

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
