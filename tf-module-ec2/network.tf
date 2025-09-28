provider "aws" {
  region = "ap-south-1"
}

module "ec2-instance" {
  source        = "terraform-aws-modules/ec2-instance/aws"
  version       = "6.1.1"
  name          = "single-instance"
  instance_type = "t2.micro"
  tags = {
    name        = "module-project"
    Terraform   = "true"
    Environment = "dev"
  }
}
