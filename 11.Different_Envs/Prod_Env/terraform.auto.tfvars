rg_100_name     = "etp_prod_rg200"
rg_100_location = "eastus"
rg_100_tags = {
    "owner" = "Live"
}
# vnet & subNet
vn_01_name = "etp_prod_vn_01"
ip_add = ["172.16.0.0/16"]
ip_dns = ["10.0.0.4", "10.0.0.5"]
pr_subnet_name = "private_subnet01"
pb_subnet_name = "public_subnet01"
pr_subnet_ip = ["172.16.1.0/24"]
pb_subnet_ip = ["172.16.2.0/24"]

# Nsg
nsg_01_name = "etp_prod_nsg01"

# vm
vm_01_name = "etp_prod_vm_01"
