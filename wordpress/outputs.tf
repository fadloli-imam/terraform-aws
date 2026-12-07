output "alb_dns_name" {
  description = "DNS name ALB, arahkan domain ke sini"
  value       = aws_lb.main.dns_name
}

output "rds_endpoint" {
  description = "Endpoint RDS MariaDB"
  value       = aws_db_instance.mariadb.address
  sensitive   = true
}

output "s3_bucket_name" {
  value = aws_s3_bucket.assets.bucket
}

output "ec2_public_ips" {
  value = aws_instance.wordpress[*].public_ip
}