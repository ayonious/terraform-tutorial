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

resource "aws_security_group" "web" {       # a firewall for EC2 instances, it blocks everything until we add rules
  name        = "terraform-prac-web"        # the name shown in the AWS console
  description = "Allow web traffic on HTTP" # explains the security group to people, cannot be changed later
}

resource "aws_vpc_security_group_ingress_rule" "http" { # a rule for traffic coming in
  security_group_id = aws_security_group.web.id         # which security group the rule belongs to
  cidr_ipv4         = "0.0.0.0/0"                       # who may connect, here every IPv4 address
  ip_protocol       = "tcp"                             # the kind of traffic web pages use
  from_port         = 80                                # first open port, 80 is for http
  to_port           = 80                                # last open port, so only port 80 is open
}

resource "aws_vpc_security_group_egress_rule" "all" { # a rule for traffic going out
  security_group_id = aws_security_group.web.id       # which security group the rule belongs to
  cidr_ipv4         = "0.0.0.0/0"                     # where the EC2 instance may connect to, here anywhere
  ip_protocol       = "-1"                            # -1 means every kind of traffic and every port
}

resource "aws_instance" "web" {                        # the EC2 instance
  ami                    = "ami-0a925b514f77b3e1e"     # the AMI to start from, here Amazon Linux 2023
  instance_type          = "t3.micro"                  # instance type: 2 virtual CPUs, 1 GB memory
  vpc_security_group_ids = [aws_security_group.web.id] # put our security group around the EC2 instance

  # This script runs once, when the EC2 instance starts for the first time. It shows the files in /web as a web page.
  user_data = <<-EOF
    #!/bin/bash
    mkdir /web && cd /web
    echo "Hello World!" > index.html
    python3 -m http.server 80 &
  EOF

  tags = {                      # labels on the EC2 instance
    Name = "terraform-prac-web" # the name shown in the AWS console
  }
}

output "url" {                                    # a value printed after apply
  value = "http://${aws_instance.web.public_ip}/" # the address of the web page
}
