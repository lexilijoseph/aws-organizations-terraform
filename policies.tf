
resource "aws_organizations_policy" "production_security" {
  name        = "Production-Security-Guardrails"
  description = "Prevent disabling audit and configuration monitoring"
  type        = "SERVICE_CONTROL_POLICY"

  content = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid    = "PreventCloudTrailTampering"
        Effect = "Deny"

        Action = [
          "cloudtrail:StopLogging",
          "cloudtrail:DeleteTrail"
        ]

        Resource = "*"
      },
      {
        Sid    = "PreventConfigTampering"
        Effect = "Deny"

        Action = [
          "config:StopConfigurationRecorder",
          "config:DeleteConfigurationRecorder"
        ]

        Resource = "*"
      }
    ]
  })
}

resource "aws_organizations_policy_attachment" "production_security" {
  policy_id = aws_organizations_policy.production_security.id
  target_id = aws_organizations_organizational_unit.production.id
}
