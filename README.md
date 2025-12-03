# Azure Terraform Infrastructure

This project deploys a secure Azure infrastructure in France Central using Terraform.

## Architecture

- **Resource Group**: General container for all resources.
- **VNet**: 10.0.0.0/16 with 3 subnets:
  - `db` (10.0.1.0/24): Contains Database VM and Key Vault.
  - `front` (10.0.2.0/24): Contains Frontend VMs.
  - `admin` (10.0.3.0/24): Contains Application Gateway.
- **Security**:
  - NSGs configured for strict traffic control.
  - Key Vault accessible only via Private Endpoint/Service Endpoint and Managed Identity.
  - VMs use Managed Identities.
- **Compute**:
  - 1 DB VM (Standard_B2as_v2, Ubuntu 22.04).
  - 2 Frontend VMs (Standard_B2as_v2, Ubuntu 22.04).
- **Ingress**:
  - Application Gateway Standard_v2 with Public IP.

## Prerequisites

- Terraform >= 1.0
- Azure CLI installed and logged in (`az login`).

## Usage

### Deploy

Run the deployment script:

```bash
./deploy.sh
```

This will initialize Terraform, validate the configuration, and apply the changes.

### Destroy

To remove all resources:

```bash
./destroy.sh
```

## Outputs

After deployment, the following outputs will be displayed:

- `app_gateway_public_ip`: Public IP of the Application Gateway.
- `vm_db_private_ip`: Private IP of the Database VM.
- `key_vault_uri`: URI of the Key Vault.
- `resource_group_id`: ID of the Resource Group.
