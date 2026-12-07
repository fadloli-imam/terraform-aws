resource "aws_db_instance" "mariadb" {
  identifier              = "wordpress-lab-db"
  engine                  = "mariadb"
  engine_version          = "10.11"
  instance_class          = "db.t3.micro"
  allocated_storage       = 20
  storage_type            = "gp2"
  db_name                 = "wordpress"
  username                = "wpuser"
  password                = var.db_password
  parameter_group_name    = "default.mariadb10.11"
  skip_final_snapshot     = true
  publicly_accessible     = false
  vpc_security_group_ids  = [aws_security_group.rds.id]
  db_subnet_group_name    = aws_db_subnet_group.main.name
  multi_az                = false
  backup_retention_period = 0
}

resource "aws_db_subnet_group" "main" {
  name       = "wordpress-lab-db-subnet"
  subnet_ids = aws_subnet.private[*].id   # ← private subnet
}