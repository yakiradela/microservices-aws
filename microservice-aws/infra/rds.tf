resource "aws_db_instance" "postgres" {
    identifier = "microservices-postgres"
    engine = "postgres"
    instance_class = "db.t3.micro"
    allocated_storage = 20 
    name = var.db_name
    username = var.db_username
    password = var.db_password
    publicly_accessible = false 
    skip_final_snapshot = true 

    vpc_security_group_ids = [module.vpc.default_security_group_id]
    db_subnet_group_name = aws_db_subnet_group.default.name 
}

resource "aws_db_subnet_group" "default" {
    name = "db-subnet-group"
    subnet_ids = module.vpc.private_subnets
}
