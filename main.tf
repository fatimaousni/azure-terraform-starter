terraform {
  required_version = ">= 1.3.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.75"
    }
  }
}

provider "azurerm" {
  features {}
}

# ─── Resource Group ───────────────────────────────────────────────────────────
resource "azurerm_resource_group" "main" {
  name     = "${var.project_name}-rg"
  location = var.location
  tags     = var.tags
}

# ─── Network Module ───────────────────────────────────────────────────────────
module "network" {
  source = "./modules/network"

  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  project_name        = var.project_name
  vnet_address_space  = var.vnet_address_space
  subnet_prefix       = var.subnet_prefix
  allowed_ssh_ips     = var.allowed_ssh_ips
  tags                = var.tags
}

# ─── VM Module ────────────────────────────────────────────────────────────────
module "vm" {
  source = "./modules/vm"

  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  project_name        = var.project_name
  subnet_id           = module.network.subnet_id
  nsg_id              = module.network.nsg_id
  vm_size             = var.vm_size
  admin_username      = var.admin_username
  ssh_public_key_path = var.ssh_public_key_path
  tags                = var.tags
}
