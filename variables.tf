variable "site_recovery_vmware_replicated_vms" {
  description = <<EOT
Map of site_recovery_vmware_replicated_vms, attributes below
Required:
    - appliance_name
    - name
    - physical_server_credential_name
    - recovery_replication_policy_id
    - recovery_vault_id
    - source_vm_name
    - target_resource_group_id
    - target_vm_name
Optional:
    - default_log_storage_account_id
    - default_recovery_disk_type
    - default_target_disk_encryption_set_id
    - license_type
    - multi_vm_group_name
    - target_availability_set_id
    - target_boot_diagnostics_storage_account_id
    - target_network_id
    - target_proximity_placement_group_id
    - target_vm_size
    - target_zone
    - test_network_id
    - managed_disk (block):
        - disk_id (required)
        - log_storage_account_id (optional)
        - target_disk_encryption_set_id (optional)
        - target_disk_type (required)
    - network_interface (block):
        - is_primary (required)
        - source_mac_address (required)
        - target_static_ip (optional)
        - target_subnet_name (optional)
        - test_subnet_name (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    appliance_name                             = string
    name                                       = string
    physical_server_credential_name            = string
    recovery_replication_policy_id             = string
    recovery_vault_id                          = string
    source_vm_name                             = string
    target_resource_group_id                   = string
    target_vm_name                             = string
    default_log_storage_account_id             = optional(string)
    default_recovery_disk_type                 = optional(string)
    default_target_disk_encryption_set_id      = optional(string)
    license_type                               = optional(string)
    multi_vm_group_name                        = optional(string)
    target_availability_set_id                 = optional(string)
    target_boot_diagnostics_storage_account_id = optional(string)
    target_network_id                          = optional(string)
    target_proximity_placement_group_id        = optional(string)
    target_vm_size                             = optional(string)
    target_zone                                = optional(string)
    test_network_id                            = optional(string)
    managed_disk = optional(list(object({
      disk_id                       = string
      log_storage_account_id        = optional(string)
      target_disk_encryption_set_id = optional(string)
      target_disk_type              = string
    })))
    network_interface = optional(list(object({
      is_primary         = bool
      source_mac_address = string
      target_static_ip   = optional(string)
      target_subnet_name = optional(string)
      test_subnet_name   = optional(string)
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_vmware_replicated_vms : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_vmware_replicated_vms : (
        length(v.source_vm_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_vmware_replicated_vms : (
        length(v.appliance_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_vmware_replicated_vms : (
        length(v.physical_server_credential_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_vmware_replicated_vms : (
        v.license_type == null || (contains(["NoLicenseType", "NotSpecified", "WindowsServer"], v.license_type))
      )
    ])
    error_message = "must be one of: \"NoLicenseType\", \"NotSpecified\", \"WindowsServer\""
  }
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_vmware_replicated_vms : (
        length(v.target_vm_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_vmware_replicated_vms : (
        v.default_log_storage_account_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.default_log_storage_account_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_vmware_replicated_vms : (
        v.default_recovery_disk_type == null || (contains(["Premium_LRS", "PremiumV2_LRS", "Premium_ZRS", "Standard_LRS", "StandardSSD_LRS", "StandardSSD_ZRS", "UltraSSD_LRS"], v.default_recovery_disk_type))
      )
    ])
    error_message = "must be one of: \"Premium_LRS\", \"PremiumV2_LRS\", \"Premium_ZRS\", \"Standard_LRS\", \"StandardSSD_LRS\", \"StandardSSD_ZRS\", \"UltraSSD_LRS\""
  }
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_vmware_replicated_vms : (
        v.default_target_disk_encryption_set_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.default_target_disk_encryption_set_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_vmware_replicated_vms : (
        v.multi_vm_group_name == null || (length(v.multi_vm_group_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_vmware_replicated_vms : (
        v.target_vm_size == null || (length(v.target_vm_size) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_vmware_replicated_vms : (
        v.target_availability_set_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.target_availability_set_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_vmware_replicated_vms : (
        v.target_zone == null || (length(v.target_zone) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_vmware_replicated_vms : (
        v.target_network_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.target_network_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_vmware_replicated_vms : (
        v.managed_disk == null || alltrue([for item in v.managed_disk : (length(item.disk_id) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_vmware_replicated_vms : (
        v.managed_disk == null || alltrue([for item in v.managed_disk : (contains(["Premium_LRS", "PremiumV2_LRS", "Premium_ZRS", "Standard_LRS", "StandardSSD_LRS", "StandardSSD_ZRS", "UltraSSD_LRS"], item.target_disk_type))])
      )
    ])
    error_message = "must be one of: \"Premium_LRS\", \"PremiumV2_LRS\", \"Premium_ZRS\", \"Standard_LRS\", \"StandardSSD_LRS\", \"StandardSSD_ZRS\", \"UltraSSD_LRS\""
  }
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_vmware_replicated_vms : (
        v.network_interface == null || alltrue([for item in v.network_interface : (can(regex("^[a-fA-F0-9]{2}(:[a-fA-F0-9]{2}){5}$", item.source_mac_address)))])
      )
    ])
    error_message = "The `source_mac_address` must be in format `00:00:00:00:00:00`"
  }
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_vmware_replicated_vms : (
        v.network_interface == null || alltrue([for item in v.network_interface : (item.target_subnet_name == null || (length(item.target_subnet_name) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_vmware_replicated_vms : (
        v.network_interface == null || alltrue([for item in v.network_interface : (item.test_subnet_name == null || (length(item.test_subnet_name) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 17 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

