# Adopts the stack created by hand in the Spacelift UI, see README.
import {
  to = spacelift_stack.admin
  id = "surveyor"
}

resource "spacelift_stack" "admin" {
  name        = "surveyor"
  description = "Manages this Spacelift account"

  repository   = "surveyor"
  branch       = "main"
  project_root = "spacelift"

  space_id                         = "root"
  manage_state                     = true
  protect_from_deletion            = true
  enable_local_preview             = true
  enable_well_known_secret_masking = true

  opentofu {
    version = "1.13.11"
  }
}

resource "spacelift_space" "workloads" {
  name            = "workloads"
  description     = "Stacks that manage cloud infrastructure"
  parent_space_id = "root"

  # Lets stacks here attach policies and contexts defined in root.
  inherit_entities = true
}
