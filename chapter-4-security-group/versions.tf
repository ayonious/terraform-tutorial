terraform {                   # settings for Terraform itself
  required_version = ">= 1.5" # oldest Terraform version that may run this code

  required_providers {          # plugins this code needs
    aws = {                     # "aws" is the local name of the plugin
      source  = "hashicorp/aws" # where to download it: registry.terraform.io/hashicorp/aws
      version = "~> 6.0"        # any 6.x version, but not 7.0
    }
  }
}
