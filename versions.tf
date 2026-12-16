terraform {
  required_version = "~> 1.5.7"

  required_providers {
    # Update these to reflect the actual requirements of your module
    random = {
      source  = "hashicorp/random"
      version = ">= 3.6"
    }
  }
}
