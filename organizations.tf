
resource "aws_organizations_organization" "company" {
  feature_set = "ALL"

  enabled_policy_types = [
    "SERVICE_CONTROL_POLICY"
  ]
}

resource "aws_organizations_organizational_unit" "development" {
  name      = "Development"
  parent_id = aws_organizations_organization.company.roots[0].id
}

resource "aws_organizations_organizational_unit" "testing" {
  name      = "Testing"
  parent_id = aws_organizations_organization.company.roots[0].id
}

resource "aws_organizations_organizational_unit" "production" {
  name      = "Production"
  parent_id = aws_organizations_organization.company.roots[0].id
}
