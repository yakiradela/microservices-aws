data "aws_iam_policy_document" "irsa_assume_role" {
    statement {
      effect = "Allow"

      principals {
        type = "Federated"
        identifiers = [module.eks.oidc_provider_arn]
      }

      actions = ["sts:AssumeRoleWebIdentity"]

      condition {
        test = "StrinEquals"
        variable = "${module.eks.oidc_provider_url}:sub"
        values = ["system:serviceaccount:default:backend-sa"]
      }
    }
}

resource "aws_iam_role" "backend_irsa" {
    name = "irsa-backend-role"
    assume_role_policy = data.aws_iam_policy_document.irsa_assume_role.json 
}

resource "aws_iam_role_policy_attachment" "secretsmanager" {
    role = aws_iam_role.backend_irsa.name 
    policy_arn = "arn:aws:iam::aws:policy/SecretManagerReadWrite"
