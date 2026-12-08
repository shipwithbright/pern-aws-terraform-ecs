resource "aws_db_subnet_group" "main" {
  name       = var.name
  subnet_ids = aws_subnet.private[*].id
}

resource "aws_db_instance" "main" {
  identifier = var.name

  engine         = "postgres"
  engine_version = "16"
  instance_class = "db.t4g.micro"

  allocated_storage = 20 # GB, the free tier limit
  storage_type      = "gp3"
  storage_encrypted = true

  db_name  = "cmfund_investment"
  username = "dbadmin"

  # AWS generates the password and keeps it in Secrets Manager.
  # It never appears in your code.
  manage_master_user_password = true

  db_subnet_group_name   = aws_db_subnet_group.main.name
  vpc_security_group_ids = [aws_security_group.db.id]
  publicly_accessible    = false
  multi_az               = false

  backup_retention_period = 1
  skip_final_snapshot     = true  # dev only
  deletion_protection     = false # dev only
  apply_immediately       = true
}
