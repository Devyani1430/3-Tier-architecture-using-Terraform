terraform {
  backend "s3" {
    bucket = "terraform-3-tier-backend-bucket"
    key = "terraform.tfstate"
    region = "us-west-1"
  }
}

provider "aws" {
  region = var.region
}

# Create VPC

resource "aws_vpc" "my-vpc" {
  cidr_block = var.vpc-cidr
  tags = {
    Name = "${var.project-name}-VPC"
  }
}

# Create Private Subnet

resource "aws_subnet" "Private-subnet" {
  vpc_id = aws_vpc.my-vpc.id
  cidr_block = var.private-cidr
  availability_zone = var.AZ1
  tags = {
    Name = "${var.project-name}-"
  }
}

# Create Public Subnet

resource "aws_subnet" "Public-subnet" {
  vpc_id = aws_vpc.my-vpc.id
  cidr_block = var.public-cidr
  availability_zone = var.AZ2
  map_public_ip_on_launch = true
  tags = {
    Name = "${var.project-name}-public-subnet"
  }
}

# Create Internet Gateway

resource "aws_internet_gateway" "my-IGW" {
  vpc_id = aws_vpc.my-vpc.id
  tags = {
    Name = "${var.project-name}-IGW"
  }
}

# Create default Route Table

resource "aws_default_route_table" "main-RT" {
    default_route_table_id = aws_vpc.my-vpc.default_route_table_id
    tags = {
      Name = "${var.project-name}-main-RT"
    }
}

# Create route in main RT

resource "aws_route" "aws-route" {
  route_table_id = aws_default_route_table.main-RT.id
  destination_cidr_block = var.IGW-cidr
  gateway_id = aws_internet_gateway.my-IGW.id
}

# Create Elastic IP

resource "aws_eip" "Eip" {
  domain = "vpc"
}

# Create NatGateway

resource "aws_nat_gateway" "NatGateway" {
  allocation_id = aws_eip.Eip.id
  subnet_id = aws_subnet.Public-subnet.id
  tags = {
    Name = "${var.project-name}-NATGateway"
  }
  depends_on = [ aws_internet_gateway.my-IGW ]
}

# Create private Route table

resource "aws_route_table" "Private_RT" {
    vpc_id = aws_vpc.my-vpc.id
    tags = {
        Name = "${var.project-name}-Private-RT"
    }
}

# add route of NAT gateway in private RT
resource "aws_route" "aws-route2" {
    route_table_id = aws_route_table.Private_RT.id
    destination_cidr_block = var.NAT-cidr
    gateway_id = aws_nat_gateway.NatGateway.id
}


# Association

resource "aws_route_table_association" "a" {
  subnet_id = aws_subnet.Private-subnet.id
  route_table_id = aws_route_table.Private_RT.id
}

#  Create Security Group

resource "aws_security_group" "my-SG" {
  vpc_id = aws_vpc.my-vpc.id
  tags = {
    Name = "${var.project-name}-SG"
  }
  description = "alllow ssh,http,mysql traffic"

  ingress {
    protocol = "tcp"
    to_port = 22
    from_port = 22
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    protocol = "tcp"
    to_port = 80
    from_port = 80
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    protocol = "tcp"
    to_port = 3306
    from_port = 3306
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    protocol = -1
    to_port = 0
    from_port = 0
    cidr_blocks = ["0.0.0.0/0"]
 } 

 depends_on = [ aws_vpc.my-vpc ]  # Explicit Dependancy
}

# Create Public Server (Proxy)

resource "aws_instance" "public-server" {
  subnet_id = aws_subnet.Public-subnet.id
  ami = var.AMI
  instance_type = var.instance-type
  key_name = var.key
  vpc_security_group_ids = [aws_security_group.my-SG.id]
  tags = {
    Name = "${var.project-name}-Proxy-server"
  }

  depends_on = [ aws_security_group.my-SG ]

}

# Create a private server (app-server)

resource "aws_instance" "private_server1" {
  subnet_id = aws_subnet.Private-subnet.id
  ami = var.AMI
  instance_type = var.instance-type
  key_name = var.key
  vpc_security_group_ids = [aws_security_group.my-SG.id]
  tags = {
    Name = "${var.project-name}-app-server"
  }
  depends_on = [ aws_security_group.my-SG ]
}

# Create a private server (db-server)

resource "aws_instance" "private_server2" {
  subnet_id = aws_subnet.Private-subnet.id
  ami = var.AMI
  instance_type = var.instance-type
  key_name = var.key
  vpc_security_group_ids = [aws_security_group.my-SG.id]
  tags = {
    Name = "${var.project-name}-db-server"
  }
  depends_on = [ aws_security_group.my-SG ]
}
