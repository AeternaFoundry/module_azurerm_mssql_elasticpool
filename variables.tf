variable "mssql_elasticpools" {
  description = <<EOT
Map of mssql_elasticpools, attributes below
Required:
    - location
    - name
    - resource_group_name
    - server_name
    - per_database_settings (block):
        - max_capacity (required)
        - min_capacity (required)
    - sku (block):
        - capacity (required)
        - family (optional)
        - name (required)
        - tier (required)
Optional:
    - enclave_type
    - high_availability_replica_count
    - license_type
    - maintenance_configuration_name
    - max_size_bytes
    - max_size_gb
    - tags
    - zone_redundant
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    location                        = string
    name                            = string
    resource_group_name             = string
    server_name                     = string
    enclave_type                    = optional(string)
    high_availability_replica_count = optional(number)
    license_type                    = optional(string)
    maintenance_configuration_name  = optional(string)
    max_size_bytes                  = optional(number)
    max_size_gb                     = optional(number)
    tags                            = optional(map(string))
    zone_redundant                  = optional(bool)
    per_database_settings = object({
      max_capacity = number
      min_capacity = number
    })
    sku = object({
      capacity = number
      family   = optional(string)
      name     = string
      tier     = string
    })
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.mssql_elasticpools : (
        can(regex("^[^&%\\\\\\/?]{0,127}[^\\s.&%\\\\\\/?]$", v.name))
      )
    ])
    error_message = "can't end with '.' or ' ', can't contain '%,&,\\,/,?' or control characters, and can't have more than 128 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_elasticpools : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_elasticpools : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_elasticpools : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_elasticpools : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_elasticpools : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_elasticpools : (
        can(regex("^[0-9a-z]([-0-9a-z]{0,61}[0-9a-z])?$", v.server_name))
      )
    ])
    error_message = "can contain only lowercase letters, numbers, and '-', but can't start or end with '-' or have more than 63 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_elasticpools : (
        contains(["BasicPool", "StandardPool", "PremiumPool", "GP_Gen4", "GP_Gen5", "GP_Fsv2", "GP_DC", "BC_Gen4", "BC_Gen5", "BC_DC", "HS_Gen5", "HS_PRMS", "HS_MOPRMS"], v.sku.name)
      )
    ])
    error_message = "must be one of: \"BasicPool\", \"StandardPool\", \"PremiumPool\", \"GP_Gen4\", \"GP_Gen5\", \"GP_Fsv2\", \"GP_DC\", \"BC_Gen4\", \"BC_Gen5\", \"BC_DC\", \"HS_Gen5\", \"HS_PRMS\", \"HS_MOPRMS\""
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_elasticpools : (
        v.sku.capacity >= 0
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_elasticpools : (
        contains(["Basic", "Standard", "Premium", "GeneralPurpose", "BusinessCritical", "Hyperscale"], v.sku.tier)
      )
    ])
    error_message = "must be one of: \"Basic\", \"Standard\", \"Premium\", \"GeneralPurpose\", \"BusinessCritical\", \"Hyperscale\""
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_elasticpools : (
        v.sku.family == null || (contains(["Gen4", "Gen5", "Fsv2", "DC", "MOPRMS", "PRMS"], v.sku.family))
      )
    ])
    error_message = "must be one of: \"Gen4\", \"Gen5\", \"Fsv2\", \"DC\", \"MOPRMS\", \"PRMS\""
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_elasticpools : (
        v.maintenance_configuration_name == null || (contains(["SQL_Default", "SQL_EastUS_DB_1", "SQL_EastUS2_DB_1", "SQL_SoutheastAsia_DB_1", "SQL_AustraliaEast_DB_1", "SQL_NorthEurope_DB_1", "SQL_SouthCentralUS_DB_1", "SQL_WestUS2_DB_1", "SQL_UKSouth_DB_1", "SQL_WestEurope_DB_1", "SQL_EastUS_DB_2", "SQL_EastUS2_DB_2", "SQL_WestUS2_DB_2", "SQL_SoutheastAsia_DB_2", "SQL_AustraliaEast_DB_2", "SQL_NorthEurope_DB_2", "SQL_SouthCentralUS_DB_2", "SQL_UKSouth_DB_2", "SQL_WestEurope_DB_2", "SQL_AustraliaSoutheast_DB_1", "SQL_BrazilSouth_DB_1", "SQL_CanadaCentral_DB_1", "SQL_CanadaEast_DB_1", "SQL_CentralUS_DB_1", "SQL_EastAsia_DB_1", "SQL_FranceCentral_DB_1", "SQL_GermanyWestCentral_DB_1", "SQL_CentralIndia_DB_1", "SQL_SouthIndia_DB_1", "SQL_JapanEast_DB_1", "SQL_JapanWest_DB_1", "SQL_NorthCentralUS_DB_1", "SQL_UKWest_DB_1", "SQL_WestUS_DB_1", "SQL_AustraliaSoutheast_DB_2", "SQL_BrazilSouth_DB_2", "SQL_CanadaCentral_DB_2", "SQL_CanadaEast_DB_2", "SQL_CentralUS_DB_2", "SQL_EastAsia_DB_2", "SQL_FranceCentral_DB_2", "SQL_GermanyWestCentral_DB_2", "SQL_CentralIndia_DB_2", "SQL_SouthIndia_DB_2", "SQL_JapanEast_DB_2", "SQL_JapanWest_DB_2", "SQL_NorthCentralUS_DB_2", "SQL_UKWest_DB_2", "SQL_WestUS_DB_2", "SQL_WestCentralUS_DB_1", "SQL_FranceSouth_DB_1", "SQL_WestCentralUS_DB_2", "SQL_FranceSouth_DB_2", "SQL_SwitzerlandNorth_DB_1", "SQL_SwitzerlandNorth_DB_2", "SQL_BrazilSoutheast_DB_1", "SQL_UAENorth_DB_1", "SQL_BrazilSoutheast_DB_2", "SQL_UAENorth_DB_2", "SQL_SouthAfricaNorth_DB_1", "SQL_SouthAfricaNorth_DB_2", "SQL_WestUS3_DB_1", "SQL_WestUS3_DB_2", "SQL_SwedenCentral_DB_1", "SQL_SwedenCentral_DB_2"], v.maintenance_configuration_name))
      )
    ])
    error_message = "must be one of: \"SQL_Default\", \"SQL_EastUS_DB_1\", \"SQL_EastUS2_DB_1\", \"SQL_SoutheastAsia_DB_1\", \"SQL_AustraliaEast_DB_1\", \"SQL_NorthEurope_DB_1\", \"SQL_SouthCentralUS_DB_1\", \"SQL_WestUS2_DB_1\", \"SQL_UKSouth_DB_1\", \"SQL_WestEurope_DB_1\", \"SQL_EastUS_DB_2\", \"SQL_EastUS2_DB_2\", \"SQL_WestUS2_DB_2\", \"SQL_SoutheastAsia_DB_2\", \"SQL_AustraliaEast_DB_2\", \"SQL_NorthEurope_DB_2\", \"SQL_SouthCentralUS_DB_2\", \"SQL_UKSouth_DB_2\", \"SQL_WestEurope_DB_2\", \"SQL_AustraliaSoutheast_DB_1\", \"SQL_BrazilSouth_DB_1\", \"SQL_CanadaCentral_DB_1\", \"SQL_CanadaEast_DB_1\", \"SQL_CentralUS_DB_1\", \"SQL_EastAsia_DB_1\", \"SQL_FranceCentral_DB_1\", \"SQL_GermanyWestCentral_DB_1\", \"SQL_CentralIndia_DB_1\", \"SQL_SouthIndia_DB_1\", \"SQL_JapanEast_DB_1\", \"SQL_JapanWest_DB_1\", \"SQL_NorthCentralUS_DB_1\", \"SQL_UKWest_DB_1\", \"SQL_WestUS_DB_1\", \"SQL_AustraliaSoutheast_DB_2\", \"SQL_BrazilSouth_DB_2\", \"SQL_CanadaCentral_DB_2\", \"SQL_CanadaEast_DB_2\", \"SQL_CentralUS_DB_2\", \"SQL_EastAsia_DB_2\", \"SQL_FranceCentral_DB_2\", \"SQL_GermanyWestCentral_DB_2\", \"SQL_CentralIndia_DB_2\", \"SQL_SouthIndia_DB_2\", \"SQL_JapanEast_DB_2\", \"SQL_JapanWest_DB_2\", \"SQL_NorthCentralUS_DB_2\", \"SQL_UKWest_DB_2\", \"SQL_WestUS_DB_2\", \"SQL_WestCentralUS_DB_1\", \"SQL_FranceSouth_DB_1\", \"SQL_WestCentralUS_DB_2\", \"SQL_FranceSouth_DB_2\", \"SQL_SwitzerlandNorth_DB_1\", \"SQL_SwitzerlandNorth_DB_2\", \"SQL_BrazilSoutheast_DB_1\", \"SQL_UAENorth_DB_1\", \"SQL_BrazilSoutheast_DB_2\", \"SQL_UAENorth_DB_2\", \"SQL_SouthAfricaNorth_DB_1\", \"SQL_SouthAfricaNorth_DB_2\", \"SQL_WestUS3_DB_1\", \"SQL_WestUS3_DB_2\", \"SQL_SwedenCentral_DB_1\", \"SQL_SwedenCentral_DB_2\""
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_elasticpools : (
        v.per_database_settings.min_capacity >= 0.0
      )
    ])
    error_message = "must be at least 0.0"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_elasticpools : (
        v.per_database_settings.max_capacity >= 0.0
      )
    ])
    error_message = "must be at least 0.0"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_elasticpools : (
        v.max_size_bytes == null || (v.max_size_bytes >= 0)
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_elasticpools : (
        v.max_size_gb == null || (v.max_size_gb >= 0)
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_elasticpools : (
        v.enclave_type == null || (contains(["Default", "VBS"], v.enclave_type))
      )
    ])
    error_message = "must be one of: \"Default\", \"VBS\""
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_elasticpools : (
        v.license_type == null || (contains(["BasePrice", "LicenseIncluded"], v.license_type))
      )
    ])
    error_message = "must be one of: \"BasePrice\", \"LicenseIncluded\""
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_elasticpools : (
        v.high_availability_replica_count == null || (v.high_availability_replica_count >= 0 && v.high_availability_replica_count <= 4)
      )
    ])
    error_message = "must be between 0 and 4"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_elasticpools : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

