terraform {
  required_providers {
    cato = {
      source = "catonetworks/cato"
      # version = ">= 2.0.1"
      version = ">= 2.0.0"
    }
  }
  # >= 1.16.0: import blocks live inside this module (import_from_ids). An import
  # block in a child module is a parse error before 1.16, so this is a hard floor.
  required_version = ">= 1.16.0"
}
