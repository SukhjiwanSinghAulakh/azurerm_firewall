# output "firewall_ids" {
#   value = {
#     for key, firewall in azurerm_firewall.firewall :
#     key => firewall.id
#   }
# }

# output "firewall_names" {
#   value = {
#     for key, firewall in azurerm_firewall.firewall :
#     key => firewall.name
#   }
# }

# output "firewall_private_ips" {
#   value = {
#     for key, firewall in azurerm_firewall.firewall :
#     key => firewall.ip_configuration[0].private_ip_address
#   }
# }

# output "firewall_public_ips" {
#   value = {
#     for key, firewall in azurerm_firewall.firewall :
#     key => firewall.ip_configuration[0].public_ip_address
#   }
# }