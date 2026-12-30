terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "rg-haque"
    storage_account_name = "storagehaque"
    container_name       = "dev-tfstate"
    key                  = "terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
}
