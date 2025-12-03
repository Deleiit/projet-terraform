variable "location" {
  description = "Azure region"
  default     = "France Central"
}

variable "rg_name" {
  description = "Resource Group Name"
  default     = "rg-terraform-project"
}

variable "vnet_cidr" {
  description = "VNet CIDR"
  default     = "10.0.0.0/16"
}

variable "subnet_db_cidr" {
  description = "Subnet DB CIDR"
  default     = "10.0.1.0/24"
}

variable "subnet_front_cidr" {
  description = "Subnet Front CIDR"
  default     = "10.0.2.0/24"
}

variable "subnet_admin_cidr" {
  description = "Subnet Admin CIDR"
  default     = "10.0.3.0/24"
}

variable "admin_username" {
  description = "Admin username for VMs"
  default     = "azureuser"
}

variable "admin_password" {
  description = "Admin password for VMs"
  sensitive   = true
  default     = "P@ssw0rd1234!" # In production, use SSH keys or Key Vault
}
