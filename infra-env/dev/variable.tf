variable "data_rg" {
  type = map(object({
    name     = string
    location = string
  }))
}

variable "data_vnets" {
    type = map(object({
        name                = string
        address_space       = list(string)
        location            = string
        resource_group_name = string
    }))
  
}
variable "data_subnets" {
    type = map(object({
        name                = string
        address_prefix      = string
        resource_group_name = string
        virtual_network_name = string
    }))
  
}
variable "data_akscluster" {
  type = map(object({
    name                              = string
    location                          = string
    resource_group_name               = string
    dns_prefix                        = string
    sku_tier                          = optional(string, "Free")
    role_based_access_control_enabled = optional(bool, true)
    local_account_disabled            = optional(bool, false)
    tenant_id                         = optional(string)
    azure_rbac_enabled                = optional(bool, true)
    default_node_pool = object({
      name            = string
      node_count      = number
      vm_size         = string
      subnet_key      = string
      os_disk_size_gb = optional(number, 30)
      type            = optional(string, "VirtualMachineScaleSets")
    })
  }))
}