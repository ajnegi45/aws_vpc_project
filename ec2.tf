resource "aws_instance" "webserver-pro" {
    ami="ami-0f5fcdfbd140e4ab7"
    
    instance_type = "t3.micro"
    subnet_id     = aws_subnet.my-pub-subnet.id
    vpc_security_group_ids = [ aws_security_group.ngnix-sg.id]
    associate_public_ip_address = true
    user_data = <<-EOF
              #!/bin/bash
              apt update -y
              apt install -y nginx
              systemctl start nginx
              systemctl enable nginx
              EOF

    tags = {
        Name = "webserver-pro"
    }
}