## Config Data Directory and File Names
variable "ifw_rules_json_file_path" {
  type        = string
  description = "Path to the json file containing the ifw rule data."
}

variable "section_id_to_start_after" {
  type        = string
  description = "The ID of the section after which to start adding rules."
  default     = null
}

variable "import_from_ids" {
  type        = bool
  default     = false
  description = <<-EOT
    Brownfield adoption toggle. When true, this module's sections, rules,
    sub-policies, and sub-rules are IMPORTED from their existing Cato ids (read
    from the same rules JSON export this module already parses) instead of being
    created -- adopting a tenant that already contains these objects. When false
    (default) the module creates them normally. Requires Terraform >= 1.16.0
    (import blocks inside modules).
  EOT
}
