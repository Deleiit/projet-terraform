#!/bin/bash
set -e

echo "Initializing Terraform..."
terraform init

echo "Validating Terraform configuration..."
terraform validate

echo "Applying Terraform configuration..."
terraform apply -auto-approve