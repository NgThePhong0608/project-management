# ==============================================================================
# Amazon RDS (MySQL 8.4)
# ==============================================================================

resource "aws_db_instance" "main" {
  identifier              = var.rds_identifier
  engine                  = "mysql"
  engine_version          = "8.4.9"
  instance_class          = var.rds_instance_class
  allocated_storage       = 20
  storage_type            = "gp2"
  storage_encrypted       = true
  db_name                 = var.rds_db_name
  username                = var.rds_master_username
  multi_az                = false
  publicly_accessible     = false
  backup_retention_period = 1
  deletion_protection     = false
  skip_final_snapshot     = false
  parameter_group_name    = "default.mysql8.4"
  option_group_name       = "default:mysql-8-4"
  db_subnet_group_name    = "default-${var.vpc_id}"
  vpc_security_group_ids  = [aws_security_group.rds.id]

  lifecycle {
    # Guard production/dev database against accidental replacement or destruction
    prevent_destroy = true
    ignore_changes  = [password, final_snapshot_identifier]
  }
}

