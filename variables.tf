variable "region" {
  description = "The AWS region to deploy in."
  default     = "us-east-1"
}

variable "ec2_names" {
  description = "Ec2 names"
  type        = list(string)
  default     = ["web-server-A", "web-server-B"]

}

variable "key_name" {
  description = "key for ssh connection"
  type        = string
}

variable "private_key_path" {
  description = "Path to the private key file for SSH access"
  type        = string
  sensitive   = true
}