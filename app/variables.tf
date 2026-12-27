variable "name_prefix" {
  description = "Prefix applied to resource names"
  type        = string
  default     = "cloudsec"
}

variable "environment" {
  description = "Deployment environment (e.g. dev, staging)"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for the web server"
  type        = string
}

variable "ami_id" {
  description = "AMI ID for the web server EC2 instance"
  type        = string
  default     = "ami-0c55b159cbfafe1f0"
}

variable "ssh_cidr" {
  description = "CIDR block allowed for SSH access"
  type        = string
  default     = "10.0.0.0/16"
}
