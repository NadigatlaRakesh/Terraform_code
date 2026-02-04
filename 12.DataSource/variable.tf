# resource Group
variable "rg_100" {
  
}


# Vnet 
variable "vnet_01" {
}
variable "vnet_01_ip_add" {
  type = list(string)
}
variable "vnet_01_dns_servers_ips" {
  type = list(string)
}

# subnet
variable "private_sub" {
}
variable "pr_subnet_add_pre" {
  type = list(string)
}
variable "public_sub" {
}
variable "pb_subnet_add_pre" {
  type = list(string)
}