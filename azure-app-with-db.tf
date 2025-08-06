terraform {
    required_providers {
    	azurerm = {
    	    source = "hashicorp/azurerm"
    	    version = "4.38.1"
    	}
}

provider "azurerm" {
    features {}
    subscription_id = "3d77f1dd-d051-49aa-8606-3f3d77cda1e6"
}

resource "random_integer" "ri" {
  min = 10000
  max = 99999
}

resource "azurerm_resource_group" "rg" {
    name = "TaskBoardResourceGroup${random_integer.ri.result}"
    location = "West Europe"
}

resource "azurerm_service_plan" "sp" {
    name = "teskboard-app-${random_integer.ri.result}"
    resource_group_name = azurerm_resource_group.rg.name
    location = azurerm_resource_group.rg.location
    os_type = "Linux"
    sku_name = "F1"
}

resource "azurerm_linux_web_app" "app" {
    name = "TaskBoardApp"
    resource_group_name = azurerm_resource_group.rg.name
    location = azurerm_resource_group.rg.location
    service_plan_id = azurerm_service_plan.sp.id
    
    site_config {
    	application_stack {
    	    dotnet_version = "v6.0"
    }
    always_on = false
}

resource "azurerm_app_service_source_control" "repo" {
    app_id = azurerm_linux_web_app.app.id
    repo_url = ""
    branch = "master"
    use_manual_integration = true
}




