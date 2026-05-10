output "rds_endpoint" {
  description = "The connection endpoint for the RDS instance"
  value       = aws_db_instance.main.endpoint
}

output "rds_port" {
  description = "The port the database is listening on"
  value       = aws_db_instance.main.port
}

output "rds_db_name" {
  description = "The name of the database"
  value       = aws_db_instance.main.db_name
}

output "rds_identifier" {
  description = "The identifier of the RDS instance"
  value       = aws_db_instance.main.identifier
}
