
# RPO:12 hours, RTO: 1 hour, retention: 35 days; aws backup plan for RDS and S3.

# IAM role that AWS Backup assumes to take backups
resource "aws_iam_role" "backup" {
  name = "app-aws-backup-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Service = "backup.amazonaws.com" }
      Action    = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "backup" {
  role       = aws_iam_role.backup.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSBackupServiceRolePolicyForBackup"
}

# Backup vault (AWS-managed storage for backups)
resource "aws_backup_vault" "app" {
  name = "app-backup-vault"
}

# Backup plan: every 12 hours, kept 35 days
resource "aws_backup_plan" "app" {
  name = "app-backup-plan"

  rule {
    rule_name         = "every-12-hours"
    target_vault_name = aws_backup_vault.app.name
    schedule          = "cron(0 */12 * * ? *)"

    lifecycle {
      delete_after = 35
    }
  }
}

# Assign the RDS instance to the plan
resource "aws_backup_selection" "app" {
  name         = "app-backup-selection"
  plan_id      = aws_backup_plan.app.id
  iam_role_arn = aws_iam_role.backup.arn
  resources    = [module.rdsdb.db_instance_arn]
}

# S3 versioning only on the bucket that holds files (logs and state)
resource "aws_s3_bucket_versioning" "logs" {
  bucket = "terraform-lz-indra"

  versioning_configuration {
    status = "Enabled"
  }
}