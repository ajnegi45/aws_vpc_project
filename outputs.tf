output "instance_public_ip" {
    description = "the public ip address of my NGNIX server"
    value = aws_instance.webserver-pro.public_ip
}

output "instance_url" {

    description = "the url to access my NGNIX server"
    value = "http://${aws_instance.webserver-pro.public_ip}"
}