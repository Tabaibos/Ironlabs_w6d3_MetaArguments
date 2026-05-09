# Provider para US East first created
provider "aws" {
  alias  = "us_east"
  region = "us-east-1"
}

provider "aws" {
  alias  = "eu_central"
  region = "eu-central-1"
}

data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}
##-------------------------------------------------------------------------
## added lifecycle
resource "aws_s3_bucket" "data_bucket" {
  bucket = "my-data-bucket-joaquim"

  lifecycle {
    prevent_destroy = false
  }
}
##-------------------------------------------------------------------------
## added depends_on
#resource "aws_instance" "app_server-joaquim" {
#  ami           = data.aws_ami.amazon_linux.id
#  instance_type = "t2.micro"
#
#  depends_on = [aws_s3_bucket.data_bucket]
#}

##-------------------------------------------------------------------------
## added count
#resource "aws_instance" "app_server-joaquim" {
#  count         = 3
#  ami           = data.aws_ami.amazon_linux.id
#  instance_type = "t2.micro"
#
#  depends_on = [aws_s3_bucket.data_bucket]
#}

##-------------------------------------------------------------------------
##added for_each
##resource "aws_instance" "app_server-joaquim" {
##  for_each      = toset(var.ec2_names)
##  ami           = data.aws_ami.amazon_linux.id
##  instance_type = "t2.micro"
##
##  depends_on = [aws_s3_bucket.data_bucket]
##}


##-------------------------------------------------------------------------
##added provider
##resource "aws_instance" "us_server" {
##  provider      = aws.us
##  ami           = "ami-091138d0f0d41ff90"
##  instance_type = "t2.micro"
##}
 
##resource "aws_instance" "eu_server" {
##  provider      = aws.eu
##  ami           = "ami-051eaec1417c5d4ae"
##  instance_type = "t2.micro"
##}
##-------------------------------------------------------------------------
##added provisioner 
resource "aws_instance" "app_server-joaquim" {
  provider      = aws.us_east
  ami           = data.aws_ami.amazon_linux.id
  instance_type = "t2.micro"
  key_name      = var.key_name # defined in tfvars


  connection {
    type = "ssh"
    user = "ec2-user"
    private_key = file(var.private_key_path)
    host = self.public_ip

  }

  provisioner "remote-exec" {
    inline = [
      "sudo yum update -y",
      "sudo amazon-linux-extras enable nginx1",
      "sudo yum install nginx -y",
      "sudo systemctl start nginx",
      "sudo systemctl enable nginx"
    ]
  }
}




##added connection