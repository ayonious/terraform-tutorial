terraform {                   # settings for Terraform itself
  required_version = ">= 1.5" # oldest Terraform version that may run this code

  required_providers {          # plugins this code needs
    aws = {                     # "aws" is the local name of the plugin
      source  = "hashicorp/aws" # where to download it: registry.terraform.io/hashicorp/aws
      version = "~> 6.0"        # any 6.x version, but not 7.0
    }
  }
}

provider "aws" {      # settings for the AWS plugin
  region = var.region # work in the region from the variable below
}

variable "region" {                                 # a setting you can change without editing the code
  description = "AWS region to create resources in" # explains the setting to people
  type        = string                              # the value must be text
  default     = "eu-north-1"                        # used when you do not set another region
}

# Bucket names are globally unique, so AWS gets a prefix and Terraform adds a random suffix.
resource "aws_s3_bucket" "demo" {   # "demo" is our name for it, used only inside this code
  bucket_prefix = "terraform-prac-" # start of the bucket name
}

resource "aws_s3_object" "hello" {         # a file inside the bucket
  bucket       = aws_s3_bucket.demo.id     # which bucket to put it in
  key          = "hello.txt"               # file name in the bucket
  content      = "Hello from Terraform!\n" # the text in the file, \n is a line break
  content_type = "text/plain"              # tells browsers it is plain text
}

output "bucket_name" {          # a value printed after apply
  value = aws_s3_bucket.demo.id # the bucket's full name, including the random suffix
}
