#configure the azure provider
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0.2"
    }
  }
   cloud {
    organization = "kavitha_loves_BhanuPrakash"
    workspaces {
      name = "learn-terraform-azure"
    }
  }
   required_version = ">= 1.1.0"
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "rg" {
  name     = "myTerraform"
  location = "southindia"
   tags = {
    Environment = "Terraform Laerning"
    Team = "DevOps_dileep"
  }

}
#Create a virtual network
resource "azurerm_virtual_network" "vnet" {
    name = "myTFVnet"
    address_space = ["10.0.0.0/16"]
    location = "eastus"
    resource_group_name = azurerm_resource_group.rg.name 
}