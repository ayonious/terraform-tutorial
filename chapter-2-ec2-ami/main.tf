terraform {                   # settings for Terraform itself
  required_version = ">= 1.5" # oldest Terraform version that may run this code

  required_providers {          # plugins this code needs
    aws = {                     # "aws" is the local name of the plugin
      source  = "hashicorp/aws" # where to download it: registry.terraform.io/hashicorp/aws
      version = "~> 6.0"        # any 6.x version, but not 7.0
    }
  }
}

provider "aws" {        # settings for the AWS plugin
  region = "eu-north-1" # work in Stockholm, the image ID below only exists there
}

resource "aws_instance" "demo" {          # the server
  ami           = "ami-0a925b514f77b3e1e" # the system image to start from, here Amazon Linux 2023
  instance_type = "t3.micro"              # server size: 2 virtual CPUs, 1 GB memory

  tags = {                       # labels on the server
    Name = "terraform-prac-demo" # the name shown in the AWS console
  }
}

output "instance_id" {         # a value printed after apply
  value = aws_instance.demo.id # the ID AWS gave the server
}
