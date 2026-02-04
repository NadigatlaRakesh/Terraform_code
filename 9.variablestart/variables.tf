variable "rg_100_name" {
  type = string
}
variable "rg_100_location" {
  type = string
}
variable "rg_100_tags" {
  type = map(string)
}

# VNet
variable "vn_01_name" {
  type = string
}
variable "ip_add" {
  type = list(string)
}
variable "ip_dns" {
  type = list(string)
}
variable "pr_subnet_name" {
  type = string
}
variable "pb_subnet_name" {
  type = string
}
variable "pr_subnet_ip" {
  type = list(string)
}
variable "pb_subnet_ip" {
  type = list(string)
}

# NSG

variable "nsg_01_name" {
  type = string
}

# Vm
variable "vm_01_name" {
  type = string
}