resource "aws_instance" "demo" {          # the server
  ami           = "ami-0a925b514f77b3e1e" # the system image to start from, here Amazon Linux 2023
  instance_type = "t3.micro"              # server size: 2 virtual CPUs, 1 GB memory

  tags = {                       # labels on the server
    Name = "terraform-prac-demo" # the name shown in the AWS console
  }
}
