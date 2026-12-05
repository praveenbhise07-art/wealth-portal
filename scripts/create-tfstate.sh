#!/bin/bash

RESOURCE_GROUP_NAME="rg-tfstate"
DEV_SA_ACCOUNT="sttfdevportal2026"
STAGE_SA_ACCOUNT="sttfstageportal2026"
CONTAINER_NAME="tfstate"
LOCATION="canadacentral"

# Create resource group for Terraform state
az group create --name $RESOURCE_GROUP_NAME --location $LOCATION

# Create storage account for dev and staging
az storage account create --resource-group $RESOURCE_GROUP_NAME --name $DEV_SA_ACCOUNT --location $LOCATION --sku Standard_LRS --kind StorageV2
az storage account create --resource-group $RESOURCE_GROUP_NAME --name $STAGE_SA_ACCOUNT --location $LOCATION --sku Standard_LRS --kind StorageV2

# Create tfstate container in each storage account
az storage container create --name $CONTAINER_NAME --account-name $DEV_SA_ACCOUNT
az storage container create --name $CONTAINER_NAME --account-name $STAGE_SA_ACCOUNT