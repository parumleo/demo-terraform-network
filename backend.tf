# Copyright IBM Corp. 2020, 2024
# SPDX-License-Identifier: MPL-2.0

# The block below configures Terraform to use the 'remote' backend with HCP Terraform.
# For more information, see https://www.terraform.io/docs/backends/types/remote.html
terraform {
  cloud {
    organization = "example-org-2d7f21"

    workspaces {
      name = "demo-terraform-network"
    }
  }

  required_version = ">= 1.1.2"
}
