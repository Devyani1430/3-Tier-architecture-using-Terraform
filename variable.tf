variable "region" {
  default = "us-west-1"
}


# Private subnet
variable "AZ1" {
  default = "us-west-1a"
}

# Public Subnet
variable "AZ2" {
  default = "us-west-1c"
}

variable "vpc-cidr" {
  default = "10.0.0.0/16"
}

variable "private-cidr" {
  default = "10.0.0.0/20"
}

variable "public-cidr" {
  default = "10.0.16.0/20"
}

variable "project-name" {
  default = "FCT"
}

variable "IGW-cidr" {
  default = "0.0.0.0/0"
}

variable "NAT-cidr" {
  default = "0.0.0.0/0"
}

variable "AMI" {
  default = "ami-0623300d1b7caee89"
}

variable "instance-type" {
  default = "t3.micro"
}

variable "key" {
  default = "AWS"
}