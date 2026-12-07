variable "db_password" {
  description = "Password untuk RDS MariaDB"
  type        = string
  sensitive   = true
  default     = "GantiPasswordIni123!" # Ganti sebelum apply, atau lewat -var
}

variable "key_name" {
  description = "Nama Key Pair yang sudah dibuat di AWS"
  type        = string
  default     = "wordpress-lab-key"
}