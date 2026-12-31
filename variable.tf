variable "firewalls" {
  description = "Azure Firewall configuration"

  type = map(object({

    name                = string
    resource_group_name = string
    location            = string

    virtual_network_name = string
    subnet_name          = string

    public_ip_name                = string
    public_ip_resource_group_name = string

    sku_name = optional(string, "AZFW_VNet")
    sku_tier = optional(string, "Standard")

    firewall_policy_id = optional(string, null)

    threat_intel_mode = optional(string, "Alert")

    zones = optional(list(string), ["1", "2", "3"])

    tags = optional(map(string), {})
  }))
}