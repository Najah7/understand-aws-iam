# 01: IAMユーザーを作成
resource "aws_iam_user" "tuser" {
  name = "tuser"
}

# 01: コンソールログイン用の初期パスワードを生成する
resource "aws_iam_user_login_profile" "tuser" {
  user                    = aws_iam_user.tuser.name
  password_reset_required = false
}

# 02: AWSマネージドポリシーを tuser に付与する
resource "aws_iam_user_policy_attachment" "iam_viewer" {
  user       = aws_iam_user.tuser.name
  policy_arn = "arn:aws:iam::aws:policy/IAMReadOnlyAccess"
}
