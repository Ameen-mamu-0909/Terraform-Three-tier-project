resource "aws_db_instance" "main" {
  identifier = var.db_identifier

  engine = var.engine
  engine_version = var.engine_version

  instance_class = var.instance_class
  allocated_storage = var.allocated_storage

  db_name  = var.db_name
  username = var.db_username
  password = var.db_password

  db_subnet_group_name   = aws_db_subnet_group.main.name
  vpc_security_group_ids = [var.db_sg_id]
  
  publicly_accessible = false

  skip_final_snapshot = true
}

resource "aws_db_subnet_group" "main" {

  name = "three-tier-db-subnet-group"
  subnet_ids = var.db_subnet_ids

  tags = {
    Name = "three-tier-db-subnet-group"
  }
}