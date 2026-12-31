output "url" {                                    # a value printed after apply
  value = "http://${aws_instance.web.public_ip}/" # the address of the web page
}
