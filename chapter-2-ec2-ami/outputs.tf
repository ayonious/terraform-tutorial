output "instance_id" {         # a value printed after apply
  value = aws_instance.demo.id # the ID AWS gave the server
}
