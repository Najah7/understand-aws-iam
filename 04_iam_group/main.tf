# 01: IAMユーザーを作成する
resource "aws_iam_user" "infra_user" {
  name = "infra_user"
}

# 01: コンソールログイン用の初期パスワードを生成する
resource "aws_iam_user_login_profile" "infra_user" {
  user                    = aws_iam_user.infra_user.name
  password_reset_required = false
}

# 04: 権限を比較するため、01 と同じ方法で2人目のユーザーを作成する
resource "aws_iam_user" "app_user" {
  name = "app_user"
}

# 04: 2人目のコンソールログイン用の初期パスワードを生成する
resource "aws_iam_user_login_profile" "app_user" {
  user                    = aws_iam_user.app_user.name
  password_reset_required = false
}

# 04: インフラチームのグループを作成する
resource "aws_iam_group" "infra_team" {
  name = "infra-team"
}

# 04: infra_user をインフラチームに所属させる
resource "aws_iam_group_membership" "infra_team" {
  name  = "infra-team-membership"
  group = aws_iam_group.infra_team.name
  users = [aws_iam_user.infra_user.name]
}

# 04: 02 で学んだAWSマネージドポリシーをインフラチームに付与する
resource "aws_iam_group_policy_attachment" "infra_team_iam_full_access" {
  group      = aws_iam_group.infra_team.name
  policy_arn = "arn:aws:iam::aws:policy/IAMFullAccess"
}

# 04: アプリチームのグループを作成する
resource "aws_iam_group" "app_team" {
  name = "app-team"
}

# 04: app_user をアプリチームに所属させる
resource "aws_iam_group_membership" "app_team" {
  name  = "app-team-membership"
  group = aws_iam_group.app_team.name
  users = [aws_iam_user.app_user.name]
}

# 04: アプリチームにIAMユーザーの一覧表示権限を付与する
resource "aws_iam_group_policy" "app_team_list_users" {
  name  = "list-users"
  group = aws_iam_group.app_team.name

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = "iam:ListUsers"
      Resource = "*"
    }]
  })
}
