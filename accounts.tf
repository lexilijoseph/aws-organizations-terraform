
resource "aws_organizations_account" "dev" {
  name      = "RenewableEnergy-Dev"
  email     = var.dev_email
  parent_id = aws_organizations_organizational_unit.development.id

  tags = {
    Environment = "Development"
  }

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_organizations_account" "qa" {
  name      = "RenewableEnergy-QA"
  email     = var.qa_email
  parent_id = aws_organizations_organizational_unit.testing.id

  tags = {
    Environment = "Testing"
  }

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_organizations_account" "prod" {
  name      = "RenewableEnergy-Production"
  email     = var.prod_email
  parent_id = aws_organizations_organizational_unit.production.id

  tags = {
    Environment = "Production"
  }

  lifecycle {
    prevent_destroy = true
  }
}
