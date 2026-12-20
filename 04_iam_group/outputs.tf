output "infra_user_name" {
  description = "Name of the IAM user created in this example."
  value       = aws_iam_user.infra_user.name
}

output "infra_user_console_sign_in_url" {
  description = "AWS console sign-in URL for infra_user."
  value       = "https://${var.aws_account_id}.signin.aws.amazon.com/console"
}

output "infra_user_console_password" {
  description = "Generated console password for infra_user."
  value       = aws_iam_user_login_profile.infra_user.password
  sensitive   = true
}

output "infra_team_group_name" {
  description = "Name of the infra team IAM group."
  value       = aws_iam_group.infra_team.name
}

output "app_team_group_name" {
  description = "Name of the app team IAM group."
  value       = aws_iam_group.app_team.name
}

output "app_user_name" {
  description = "Name of the IAM user in the app team."
  value       = aws_iam_user.app_user.name
}

output "app_user_console_sign_in_url" {
  description = "AWS console sign-in URL for app_user."
  value       = "https://${var.aws_account_id}.signin.aws.amazon.com/console"
}

output "app_user_console_password" {
  description = "Generated console password for app_user."
  value       = aws_iam_user_login_profile.app_user.password
  sensitive   = true
}
