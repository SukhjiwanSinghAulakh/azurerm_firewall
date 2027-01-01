
# 🔥 Azure Firewall Terraform Module

<p align="center">
  <img src="https://img.shields.io/badge/Azure-Firewall-blue?logo=microsoftazure&logoColor=white" />
  <img src="https://img.shields.io/badge/Terraform-IaC-7B42BC?logo=terraform&logoColor=white" />
  <img src="https://img.shields.io/badge/Provider-AzureRM-blue" />
  <img src="https://img.shields.io/badge/SKU-Standard-success" />
</p>

## 📌 Overview

This repository contains a reusable Terraform module to provision **Azure Firewall** using the `azurerm_firewall` resource.

The module supports multiple Azure Firewalls using `for_each` and integrates with existing Azure networking infrastructure.

### ✨ Features

- 🔥 Azure Firewall deployment
- 🔁 Multiple firewall deployments using `for_each`
- 🌐 Existing Virtual Network integration
- 📡 Existing `AzureFirewallSubnet` integration
- 🌍 Existing Standard Static Public IP integration
- 🛡️ Threat Intelligence configuration
- 📍 Availability Zone support
- 🔐 Optional Azure Firewall Policy ID
- 🏷️ Custom resource tags
- 📤 Firewall IDs, names and IP outputs

## 🏗️ Architecture

```text
Azure Subscription
│
└── Resource Group
    │
    ├── Virtual Network (Hub)
    │   │
    │   └── AzureFirewallSubnet
    │
    ├── Public IP (Standard / Static)
    │
    └── Azure Firewall
        │
        ├── Private IP
        ├── Public IP
        ├── Threat Intelligence
        └── Firewall Policy (Optional)
```

## 📁 Repository Structure

```text
azurerm_firewall/
│
├── data.tf
├── mian.tf
├── variable.tf
├── output.tf
└── README.md
```

## 📋 Prerequisites

Before deploying the module, ensure the following resources already exist:

- Azure Resource Group
- Azure Virtual Network
- Azure Firewall Subnet (`AzureFirewallSubnet`)
- Standard Static Public IP
- Azure Subscription with required permissions

**Important:** The module references existing networking resources. Create the VNet, subnet and Public IP before deploying the firewall.

## ⚙️ Terraform Configuration

### 1️⃣ Configure Firewall Variables

Add the following configuration to your `terraform.tfvars` file:

```hcl
firewalls = {

  micro = {

    name                = "dev-azure-firewall"
    resource_group_name = "dev-rg-india"
    location            = "East US"

    virtual_network_name = "dev-vnet-hub"

    # Already created in Subnet module
    subnet_name = "AzureFirewallSubnet"

    # Existing Standard Static Public IP
    public_ip_name                = "dev-pip-firewall"
    public_ip_resource_group_name = "dev-rg-india"

    sku_name = "AZFW_VNet"
    sku_tier = "Standard"

    threat_intel_mode = "Alert"

    zones = ["1", "2", "3"]

    tags = {
      Project     = "nxtops-on-app-service-Terraform"
      environment = "dev"
    }
  }
}
```

### 2️⃣ Supported Configuration

| Argument | Description |
|---|---|
| name | Azure Firewall name |
| resource_group_name | Resource Group name |
| location | Azure region |
| virtual_network_name | Existing Hub VNet |
| subnet_name | Existing AzureFirewallSubnet |
| public_ip_name | Existing Public IP |
| public_ip_resource_group_name | Public IP Resource Group |
| sku_name | Firewall SKU name |
| sku_tier | Firewall SKU tier |
| firewall_policy_id | Optional Firewall Policy ID |
| threat_intel_mode | Threat intelligence mode |
| zones | Availability Zones |
| tags | Resource tags |

### 3️⃣ Default Values

| Argument | Default |
|---|---|
| sku_name | AZFW_VNet |
| sku_tier | Standard |
| firewall_policy_id | null |
| threat_intel_mode | Alert |
| zones | ["1", "2", "3"] |
| tags | {} |

## 🚀 Deployment

Run the following commands from your Terraform environment directory.

### Initialize Terraform

```bash
terraform init
```

### Validate Configuration

```bash
terraform validate
```

### Format Terraform Files

```bash
terraform fmt -recursive
```

### Review Execution Plan

```bash
terraform plan
```

### Deploy Azure Firewall

```bash
terraform apply
```

### Destroy Resources

```bash
terraform destroy
```

**⚠️ Warning:** Destroying the configuration will delete the Azure Firewall managed by this module. Review dependent resources before proceeding.

## 📤 Terraform Outputs

The module exposes the following outputs:

| Output | Description |
|---|---|
| firewall_ids | Azure Firewall resource IDs |
| firewall_names | Azure Firewall names |
| firewall_private_ips | Firewall private IP addresses |
| firewall_public_ips | Firewall public IP addresses |

## 🔐 Security Best Practices

- Use Azure Firewall Policy for centralized rule management.
- Restrict inbound and outbound traffic using firewall rules.
- Enable Threat Intelligence in Alert or Deny mode as required.
- Use Azure Monitor and Log Analytics for firewall monitoring.
- Apply least-privilege access through Azure RBAC.
- Avoid exposing unnecessary public endpoints.
- Review network routing and UDR configuration.

## 📚 Official Documentation

- [Azure Firewall](https://learn.microsoft.com/azure/firewall/overview)
- [Terraform AzureRM Firewall](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/firewall)
- [Azure Firewall Policy](https://learn.microsoft.com/azure/firewall-manager/overview)

---

<p align="center">
  🚀 Built with Terraform | ☁️ Microsoft Azure | 🔥 Azure Firewall
</p>
