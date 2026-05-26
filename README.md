# Azure Infrastructure Starter — Terraform

> **Production-ready Azure VM deployment with modular Terraform.**  
> Deploys a complete network stack + Linux VM in under 5 minutes.

---

## What this deploys

```
Azure Subscription
└── Resource Group
    ├── Virtual Network (10.0.0.0/16)
    │   └── Subnet (10.0.1.0/24)
    ├── Network Security Group
    │   ├── Allow SSH (your IP only)
    │   └── Deny all inbound (default)
    └── Linux VM (Ubuntu 22.04 LTS)
        ├── Public IP (Static)
        └── Network Interface
```

## Prerequisites

| Tool | Version |
|------|---------|
| [Terraform](https://developer.hashicorp.com/terraform/install) | >= 1.3.0 |
| [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli) | latest |
| SSH key pair | `~/.ssh/id_rsa.pub` |

## Quick start

```bash
# 1. Authenticate to Azure
az login

# 2. Clone and enter the project
git clone https://github.com/YOUR_USERNAME/azure-terraform-starter
cd azure-terraform-starter

# 3. Configure your variables
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars — set your SSH IP and project name

# 4. Deploy
terraform init
terraform plan
terraform apply

# 5. Connect to your VM
ssh azureuser@<output_public_ip>
```

## Project structure

```
.
├── main.tf                  # Root module — wires everything together
├── variables.tf             # All input variables with defaults
├── outputs.tf               # Useful outputs (IP, SSH command)
├── terraform.tfvars.example # Config template
└── modules/
    ├── network/             # VNet, Subnet, NSG
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    └── vm/                  # Public IP, NIC, Linux VM
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```

## Key variables

| Variable | Default | Description |
|----------|---------|-------------|
| `project_name` | `myproject` | Prefix for all resource names |
| `location` | `West Europe` | Azure region |
| `vm_size` | `Standard_B1s` | VM size (~7€/month) |
| `allowed_ssh_ips` | `0.0.0.0/0` | **Restrict this to your IP!** |

## Outputs after apply

```bash
vm_public_ip     = "x.x.x.x"
ssh_command      = "ssh azureuser@x.x.x.x"
resource_group_name = "myproject-rg"
```

## Cost estimate

| Resource | Estimated cost |
|----------|---------------|
| Standard_B1s VM | ~7€/month |
| Public IP (Static) | ~3€/month |
| VNet / NSG | Free |
| **Total** | **~10€/month** |

> Run `terraform destroy` to tear everything down when not needed.

## Security notes

- SSH access is restricted by NSG — always set `allowed_ssh_ips` to your IP
- No passwords — SSH key auth only
- State files (`.tfstate`) are in `.gitignore` — never commit them
- For production, store state in Azure Blob Storage (remote backend)

## Next steps / extensions

- [ ] Add remote state backend (Azure Storage Account)
- [ ] Add a CI/CD pipeline with GitHub Actions
- [ ] Add Azure Monitor + alerts
- [ ] Multi-environment support (dev/staging/prod)

---

**Built with Terraform + Azure | Freelance DevOps — available on [Malt](https://malt.fr)**
