# Azure App Service Plans – Dev Environment

## 1. Overview

This Terraform configuration deploys Azure App Service Plans using a reusable Terraform module.

The module supports:

- Linux App Service Plan
- Windows App Service Plan
- Multiple App Service Plans using `for_each`
- Configurable SKU and worker count
- Resource Group selection
- Resource tagging
- Per-site scaling configuration
- Zone balancing configuration

## 2. Folder Structure

```text
module/
└── App-Service-Plan/
    ├── main.tf
    ├── variable.tf
    └── output.tf

env/
└── dev/
    ├── main.tf
    ├── variables.tf
    ├── terraform.tfvars
    ├── outputs.tf
    └── README.md
```

## 3. Azure Resource Configuration

| Property | Linux Plan | Windows Plan |
|---|---|---|
| App Service Plan | dev-asp-linux | dev-asp-windows |
| Resource Group | dev-rg-india | dev-rg-india |
| Location | West US 3 | West US 3 |
| OS Type | Linux | Windows |
| SKU | B1 | B1 |
| Worker Count | 1 | 1 |
| Per Site Scaling | false | false |
| Zone Balancing | false | Not configured |
| Environment | dev | dev |
| Managed By | Terraform | Terraform |

## 4. Terraform Configuration

The environment uses the following configuration in `terraform.tfvars`:

- Creates one Linux App Service Plan.
- Creates one Windows App Service Plan.
- Uses the existing `dev-rg-india` Resource Group.
- Deploys both plans in West US 3.
- Uses Basic B1 SKU.
- Configures one worker for each plan.

## 5. Prerequisites

- Azure Subscription
- Azure CLI installed
- Terraform installed
- AzureRM Provider configured
- Existing Resource Group: `dev-rg-india`
- Contributor role on the target Resource Group
- Sufficient App Service quota for B1 instances in West US 3

## 6. Important – App Service Quota

The previous deployment in East US failed because the subscription had:

| Quota Detail | Value |
|---|---:|
| B1 App Service instances limit | 0 |
| Current usage | 0 |
| Required instances | 2 |
| Required minimum quota | 2 |

The deployment location has now been changed to **West US 3**.

Before deploying, verify that the subscription has sufficient B1 App Service quota in West US 3.

Changing the region does not automatically guarantee quota availability.

If the quota is zero, submit a quota increase request through:

https://aka.ms/azure-quota

Select:
- Provider: App Service
- Subscription: Your Azure Subscription
- Region: West US 3
- Quota: B1 App Service instances
- Requested limit: 2 (if both plans share the same quota entry)

If Linux and Windows quota entries are separate, verify and request sufficient quota for both.

## 7. Terraform Deployment Steps

### Step 1 – Login to Azure

```powershell
az login
```

### Step 2 – Select Subscription

```powershell
az account set --subscription "YOUR_SUBSCRIPTION_ID"
```

### Step 3 – Initialize Terraform

```powershell
terraform init
```

### Step 4 – Format Terraform Files

```powershell
terraform fmt -recursive
```

### Step 5 – Validate Terraform Configuration

```powershell
terraform validate
```

### Step 6 – Review Deployment Plan

```powershell
terraform plan
```

### Step 7 – Deploy App Service Plans

```powershell
terraform apply
```

### Step 8 – Verify Terraform Outputs

```powershell
terraform output
```

## 8. Expected Terraform Resources

After successful deployment:

```text
dev-asp-linux
dev-asp-windows
```

Both resources will be created inside:

```text
Resource Group: dev-rg-india
Location: West US 3
```

## 9. Destroy Resources

To remove the App Service Plans managed by this Terraform configuration:

```powershell
terraform destroy
```

Review the Terraform destruction plan before confirming.

## 10. Important Notes

1. The Resource Group must exist before deployment.
2. B1 quota must be available in West US 3.
3. Linux and Windows App Service Plans are separate resources.
4. Each plan uses one worker instance.
5. Changing the OS type requires replacing the App Service Plan.
6. Zone balancing is disabled.
7. App Service Plan creation requires appropriate Azure RBAC permissions.
8. This module creates App Service Plans only; it does not create Web Apps.

## 11. Official Documentation

- Azure App Service Plans: https://learn.microsoft.com/en-us/azure/app-service/overview-hosting-plans
- Terraform AzureRM Service Plan: https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/service_plan
- Azure Quotas: https://learn.microsoft.com/en-us/azure/azure-resource-manager/management/azure-subscription-service-limits
