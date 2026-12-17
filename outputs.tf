
output "organization_id" {
  value = aws_organizations_organization.company.id
}

output "development_account_id" {
  value = aws_organizations_account.dev.id
}

output "qa_account_id" {
  value = aws_organizations_account.qa.id
}

output "production_account_id" {
  value = aws_organizations_account.prod.id
}

output "production_ou_id" {
  value = aws_organizations_organizational_unit.production.id
}
