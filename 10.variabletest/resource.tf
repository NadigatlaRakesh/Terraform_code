variable "rg_01_name" {
  type = string
  default = "etp_prod_rg_001"
}
variable "rg_01_location" {
  type = string
  default = "eastus"
}

resource "azurerm_resource_group" "name" {
  name = var.rg_01_name
  location = var.rg_01_location
}

variable "common_tags" {
  type = list(map(string, string))
  default = [
    {
      "env" = "prod",
      "owner" = "rakesh"
    }
  ]
}

variable "tags" {
  type = map(string)
  default = {
    name = "rakesh"
    age = 23
  }
}

variable "tag" {
  type = object({
    name = string
    age  = number
  })

  default = {
    name = "rakesh"
    age  = 23
  }
}