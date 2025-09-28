variable "region" {
  description = "value of region"
  type = string
  default = "ap-south-1"
}

terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.13.0"
    }
  }
}

provider "aws" {
  # Configuration options
  region = var.region
  shared_credentials_files  = ["C:/Users/91807/.aws/credentials"]
  profile = "default"
}

resource "aws_instance" "mywebserver" {
  ami = "ami-0b982602dbb32c5bd"
  instance_type = "t2.micro"
  tags = {
    Name="MyWebServer"
  }
  lifecycle {
    create_before_destroy = true
  }
}