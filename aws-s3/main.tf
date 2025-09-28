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
    random={
        source = "hashicorp/random"
        version = "3.6.2"
    }
  }
}

provider "aws" {
  # Configuration options
  region = var.region
  shared_credentials_files  = ["C:/Users/91807/.aws/credentials"]
  profile = "default"
}

resource "random_id" "random-id" {
  byte_length = 8
}

resource "aws_s3_bucket" "demo-bucket" {
  bucket = "demo-bucket-${random_id.random-id.hex}"
  depends_on = [ random_id.random-id ]
}

resource "aws_s3_object" "bucket-data" {
    bucket = aws_s3_bucket.demo-bucket.bucket
    source = "./myfile.txt"
    key = "mydata.txt"
    depends_on = [ aws_s3_bucket.demo-bucket ]
}

output "s3-name" {
  value = random_id.random-id.hex
}