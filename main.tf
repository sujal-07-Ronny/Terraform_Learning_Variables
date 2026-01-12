terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.19.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "my-ec2" {
    ami = "ami-0c02fb55956c7d316"
    instance_type = var.aws_instance_type

    root_block_device {
      delete_on_termination = true
      volume_size = var.root_voulme_size
      volume_type = var.root_voulme_type
    }
    
    tags = {
        Name = "my-ec2"
    }
}