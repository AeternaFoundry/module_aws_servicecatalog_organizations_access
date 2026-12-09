variable "servicecatalog_organizations_accesses" {
  description = <<EOT
Map of servicecatalog_organizations_accesses, attributes below
Required:
    - enabled
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    enabled = bool
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
}

