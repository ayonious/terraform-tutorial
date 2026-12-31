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
  region = "eu-north-1" # work in Stockholm, the AMI ID below only exists there
}

resource "aws_instance" "original" {      # the EC2 instance we make an AMI of
  ami           = "ami-0a925b514f77b3e1e" # the AMI to start from, here Amazon Linux 2023
  instance_type = "t3.micro"              # instance type: 2 virtual CPUs, 1 GB memory

  tags = {                           # labels on the EC2 instance
    Name = "terraform-prac-original" # the name shown in the AWS console
  }
}

resource "aws_ami_from_instance" "demo" {       # our own AMI, made from the EC2 instance above
  name               = "terraform-prac-image"   # the AMI name, you can use it only once per region
  source_instance_id = aws_instance.original.id # which EC2 instance to copy
}

resource "aws_instance" "copy" {                # a second EC2 instance, started from our AMI
  ami           = aws_ami_from_instance.demo.id # our own AMI instead of the one from Amazon
  instance_type = "t3.micro"                    # same size as the original

  tags = {                       # labels on the EC2 instance
    Name = "terraform-prac-copy" # the name shown in the AWS console
  }
}

output "ami_id" {                       # a value printed after apply
  value = aws_ami_from_instance.demo.id # the ID AWS gave our AMI
}
