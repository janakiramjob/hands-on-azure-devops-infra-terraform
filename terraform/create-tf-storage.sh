
#!/bin/bash

set -euo pipefail

# ==========================================
# Terraform Remote State Storage Setup
# ==========================================

# Set variables
# Storage account name: 3-24 lowercase alphanumeric characters
RG_NAME="rg-tfstate-prod"
LOCATION="eastus"
STORAGE_ACCOUNT="sttfstateprod${RANDOM}"
CONTAINER_NAME="tfstate"

echo "Starting Terraform state storage setup..."

# Check Azure CLI login
if ! az account show &>/dev/null; then
    echo "Please login to Azure first..."
    az login
fi

# 1. Create Resource Group
echo "Creating Resource Group..."

az group create \
    --name "$RG_NAME" \
    --location "$LOCATION"

# 2. Create Storage Account
echo "Creating Storage Account: $STORAGE_ACCOUNT..."

az storage account create \
    --resource-group "$RG_NAME" \
    --name "$STORAGE_ACCOUNT" \
    --location "$LOCATION" \
    --sku Standard_LRS \
    --encryption-services blob \
    --min-tls-version TLS1_2 \
    --allow-blob-public-access false

# 3. Enable Blob Versioning & Soft Delete
echo "Enabling Blob Versioning and Soft Delete..."

az storage account blob-service-properties update \
    --resource-group "$RG_NAME" \
    --account-name "$STORAGE_ACCOUNT" \
    --enable-versioning true \
    --enable-delete-retention true \
    --delete-retention-days 14

# 4. Create Blob Container using Entra ID authentication
echo "Creating Blob Container..."

az storage container create \
    --name "$CONTAINER_NAME" \
    --account-name "$STORAGE_ACCOUNT" \
    --auth-mode login

# 5. Display Configuration
echo ""
echo "=========================================="
echo "Terraform State Storage Created!"
echo "=========================================="
echo "Resource Group   : $RG_NAME"
echo "Location         : $LOCATION"
echo "Storage Account  : $STORAGE_ACCOUNT"
echo "Container        : $CONTAINER_NAME"
echo "=========================================="

echo ""
echo "Use the following Terraform backend configuration:"
echo ""
echo "terraform {"
echo "  backend \"azurerm\" {"
echo "    resource_group_name  = \"$RG_NAME\""
echo "    storage_account_name = \"$STORAGE_ACCOUNT\""
echo "    container_name       = \"$CONTAINER_NAME\""
echo "    key                  = \"terraform.tfstate\""
echo "    use_azuread_auth     = true"
echo "  }"
echo "}"

