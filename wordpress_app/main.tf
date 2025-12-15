terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.26.0"
    }
  }
}

provider "aws" {
  region = "eu-west-2"
}  

module "web_app_module" {
    source = "../web_app_module"

    #Input Variables
    ami = "ami-099400d52583dd8c4"
    instance_type = "t3.micro"
}

output "instance1_ip" {
    value = module.web_app_module.instance1_ip
}

