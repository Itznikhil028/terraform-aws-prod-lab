provider "aws" {
  region                      = "ap-south-1"
  access_key                  = "test"
  secret_key                  = "test"
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true
  s3_use_path_style           = true

  endpoints {
    s3       = "http://localhost:4566"
    dynamodb = "http://localhost:4566"
    ec2      = "http://localhost:4566"
    iam      = "http://localhost:4566"
  }
}

variable "environment" {
  type = string
}

variable "instance_type" {
  type = string
}

moved {
  from = aws_security_group.web_sg
  to   = module.web.aws_security_group.web_sg
}

moved {
  from = aws_instance.web
  to   = module.web.aws_instance.web
}

module "web" {
  source        = "../modules/web-server"
  name_prefix   = "cloudsec"
  environment   = var.environment
  ami_id        = "ami-0c55b159cbfafe1f0"
  instance_type = var.instance_type
}

output "instance_id" {
  value = module.web.instance_id
}

output "security_group_id" {
  value = module.web.security_group_id
}
