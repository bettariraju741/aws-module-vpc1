terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.12.0"
    }
  }
  backend "s3" {
    bucket = "aws-terraform-vpc"
    key = "terraform-vpc-demo"
    dynamodb_table = "terrform-locking"
    region = "us-east-1"
  }
}

provider "aws"{
  #configuration set
  region = "us-east-1"

}