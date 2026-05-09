output "app_server-joaquim" {
  value = aws_instance.app_server-joaquim.id
}

output "s3_bucket_name" {
  value = aws_s3_bucket.data_bucket.id
}

####output for for_each #####

####output "instance_public_ips" {
####  description = "Public IP addresses of the EC2 instances"
####  value = { for name, instance in aws_instance.app_server-joaquim :
####  name => instance.public_ip }
####}
