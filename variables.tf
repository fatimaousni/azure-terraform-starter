variable "project_name" {
  description = "Name prefix for all resources"
  type        = string
  default     = "myproject"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "West Europe"
}

variable "vnet_address_space" {
  description = "CIDR block for the Virtual Network"
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet_prefix" {
  description = "CIDR block for the main subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "allowed_ssh_ips" {
  description = "List of IPs allowed to SSH into the VM (use your public IP)"
  type        = list(string)
  default     = ["0.0.0.0/0"] # Restrict this in production!
}

variable "vm_size" {
  description = "Azure VM size"
  type        = string
  default     = "Standard_B1s" # ~7€/month — cheapest for demos
}

variable "admin_username" {
  description = "Admin username for the VM"
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key_path" {
  description = "Path to your SSH public key"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}

variable "tags" {
  description = "Tags applied to all resources"
  type        = map(string)
  default = {
    Environment = "demo"
    ManagedBy   = "Terraform"
    Project     = "azure-infra-starter"
  }
}
