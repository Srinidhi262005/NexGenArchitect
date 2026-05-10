resource "aws_db_instance" "main" {
  identifier        = "${var.project_name}-db"
  engine            = "mysql"
  engine_version    = "8.0"
  instance_class    = var.db_instance_class
  allocated_storage = var.allocated_storage
  storage_type      = "gp3"
  
  db_name  = var.db_name
  username = var.db_username
  password = var.db_password
  port     = 3306

  # Networking
  db_subnet_group_name   = var.db_subnet_group_name
  vpc_security_group_ids = [var.rds_security_group_id]
  publicly_accessible    = false

  # High Availability & Backups
  multi_az               = false # Set to true for production
  backup_retention_period = 7
  backup_window          = "03:00-04:00"

  # Security & Maintenance
  storage_encrypted   = true
  deletion_protection = false # Set to true for production
  skip_final_snapshot = true  # Set to false for production

  tags = {
    Name        = "${var.project_name}-rds"
    Environment = var.environment
  }
}
