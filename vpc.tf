#creating a VPC
resource "aws_vpc" "my-web-vpc" {
    cidr_block = "10.0.0.0/16"
    tags = {
        Name = "My-web-vpc"
    }
  
}

#Creating private subnet

resource "aws_subnet" "my-pvt-subnet" {
    cidr_block = "10.0.1.0/24"
    vpc_id = aws_vpc.my-web-vpc.id
    tags = {
        name = "my-pvt-subnet"
    }
}

#Creating Public subnet
resource "aws_subnet" "my-pub-subnet" {
    cidr_block = "10.0.2.0/24"
    vpc_id = aws_vpc.my-web-vpc.id
    tags = {
        Name = "my-pub-subnet"
    }
}

#Creating Internet Gateway
resource "aws_internet_gateway" "my-igw" {
    vpc_id = aws_vpc.my-web-vpc.id
    tags = {
        Name = "my-igw"
    }
  
}

#creating route table
resource "aws_route_table" "my-web-route" {
    vpc_id = aws_vpc.my-web-vpc.id
    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.my-igw.id
    }
}
#Associating route table
resource "aws_route_table_association" "my-web-route-asso" {
    route_table_id = aws_route_table.my-web-route.id
    subnet_id = aws_subnet.my-pub-subnet.id 
}