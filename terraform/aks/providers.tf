terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "rg-tfstate-prod"
    storage_account_name = "sttfstateprod9920"
    container_name       = "tfstate"
    key                  = "aks/private-cluster.tfstate"
    use_azuread_auth     = true
  }
}

provider "azurerm" {
  features {}
}

