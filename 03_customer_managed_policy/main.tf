# 01: IAMユーザーを作成
resource "aws_iam_user" "tuser" {
  name = "tuser"
}

# 01: コンソールログイン用の初期パスワードを生成する
resource "aws_iam_user_login_profile" "tuser" {
  user                    = aws_iam_user.tuser.name
  password_reset_required = false
}

# 03: 01 と同じ権限のカスタマーマネージドポリシーを作成する
resource "aws_iam_policy" "iam_viewer" {
  name        = "demo-iam-viewer"
  description = "Allow browsing IAM resources in the AWS console."

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = ["iam:Get*", "iam:List*"]
      Resource = "*"
    }]
  })
}

# 03: カスタマーマネージドポリシーを tuser に付与する
resource "aws_iam_user_policy_attachment" "iam_viewer" {
  user       = aws_iam_user.tuser.name
  policy_arn = aws_iam_policy.iam_viewer.arn
}
