output "cluster_endpoint" {
    value = module.eks.cluster_endpoint
}

output "cluster_name" {
    value = module.eks.cluster_name
}

output "vpc_id" {
    value = module.vpc.vpc_id 
}

output "irsa_backend_role_arn" {
    value = aws_iam_role.backend_irsa.arn
}

output "db_endpoint" {
    value = aws_db_instance.postgres.endpoint
}
