# 手を動かしながら学ぶAWS IAMの基礎 - サンプルコード

Zennの記事 [「手を動かしながら学ぶAWS IAMの基礎」](https://zenn.dev/najah/books/iam-fundamentals) のサンプルコード。

## サンプル

| ディレクトリ | 内容 |
| --- | --- |
| `01_iam_user` | IAMユーザーとインラインポリシー |
| `02_managed_policy` | AWSマネージドポリシー |
| `03_customer_managed_policy` | カスタマーマネージドポリシー |
| `04_iam_group` | IAMグループごとの権限 |
| `05_iam_role` | IAMロールの引き受け |

## 実行方法

TerraformとAWS CLIを用意し、対象アカウントにログインする。AWS Providerは `terraform` プロファイルと東京リージョンを使用する。

```sh
aws login
aws sts get-caller-identity
```

試したいディレクトリに移動して実行する。以下はIAMユーザーの例。

```sh
cd 01_iam_user
terraform init
terraform apply
```

`aws_account_id` を求められたら、`get-caller-identity` の `Account` を入力する。確認後は同じディレクトリで `terraform destroy` を実行し、同じアカウントIDを入力する。

各ディレクトリは独立したstateを持つ。一部の例では同じ名前のIAMリソースを作成するため、先に試した例を `destroy` してから次の例を実行する。`04_iam_group` の `IAMFullAccess` は強力な権限のため、確認後に必ずクリーンアップする。

## ログイン情報

`terraform output` で出力名を確認できる。パスワードは次のように取得する。

```sh
# 01〜03、05 の tuser
terraform output -raw iam_user_console_password

# 04 の infra_user と app_user
terraform output -raw infra_user_console_password
terraform output -raw app_user_console_password
```

ログインURLは対応する `*_console_sign_in_url` 出力から取得できる。パスワードとローカルstateは共有・コミットしないこと。
