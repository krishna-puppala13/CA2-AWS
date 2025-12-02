resource "aws_security_group" "db_sg" {
  name        = "CA-DBAccessSG"
  description = "Allow MySQL from web server SG only"
  vpc_id      = var.vpc_id

  ingress {
    description     = "MySQL from web server SG"
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [var.app_sg_id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "CA-DBAccessSG"
  }
}

resource "aws_db_subnet_group" "inventory" {
  name       = "ca-inventory-subnet-group"
  subnet_ids = var.private_subnet_ids

  tags = {
    Name = "CA-InventoryDBSubnetGroup"
  }
}

resource "aws_db_instance" "inventory" {
  identifier              = "ca-inventory-db"
  engine                  = "mysql"
  engine_version          = "8.0"
  instance_class          = "db.t3.micro"
  allocated_storage       = 20
  storage_type            = "gp2"
  db_name                 = var.db_name
  username                = var.db_username
  password                = var.db_password
  publicly_accessible     = false
  multi_az                = false
  vpc_security_group_ids  = [aws_security_group.db_sg.id]
  db_subnet_group_name    = aws_db_subnet_group.inventory.name
  skip_final_snapshot     = true
  deletion_protection     = false
  backup_retention_period = 0

  tags = {
    Name = "CA-InventoryDB"
  }
}
