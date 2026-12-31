resource "azurerm_firewall" "firewall" {
  for_each = var.firewalls

  name                = each.value.name
  resource_group_name = data.azurerm_resource_group.rg[each.key].name
  location            = each.value.location

  sku_name = each.value.sku_name
  sku_tier = each.value.sku_tier

  firewall_policy_id = each.value.firewall_policy_id

  threat_intel_mode = each.value.threat_intel_mode

  zones = each.value.zones

  ip_configuration {
    name                 = "${each.value.name}-ip-config"
    subnet_id            = data.azurerm_subnet.subnet[each.key].id
    public_ip_address_id = data.azurerm_public_ip.pip[each.key].id
  }

  tags = each.value.tags
}