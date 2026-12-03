resource "aws_iam_user" "admin_user" {
  name = "lucy"
  tags = {
    Descripton = "Technical Team Leader"
  }
}

resource "aws_iam_policy" "adminUser" {
  name   = "AdminUsers"
  policy = file("admin-policy.json")
}

resource "aws_iam_user_policy_attachment" "lucy-admin-access" {
  user       = aws_iam_user.admin_user.name
  policy_arn = aws_iam_policy.adminUser.arn
}

resource "aws_s3_bucket" "finance" {
  bucket = "finance-20261202"
  tags = {
    Descripton = "Finance and Payroll"
  }
}

resource "aws_s3_object" "finance-2026" {
  content = "finance-2026.txt"
  key     = "finance-2026"
  bucket  = aws_s3_bucket.finance.id
}

resource "aws_iam_group" "finance-data" {
  name = "finance-analysts"
}

resource "aws_s3_bucket_policy" "finance-policy" {
  bucket = aws_s3_bucket.finance.id
  policy = <<EOF
  {
    "Version": "2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Action": "*",
            "Resource": "arn:aws:s3:::${aws_s3_bucket.finance.id}",
            "Principal": {
              "AWS": [
                "${aws_iam_group.finance-data.arn}"
              ]
            }
        }
    ]
  }
  EOF
}

resource "aws_dynamodb_table" "cars" {
  name         = "cars"
  hash_key     = "VIN"
  billing_mode = "PAY_PER_REQUEST"
  attribute {
    name = "VIN"
    type = "S"
  }
}

resource "aws_dynamodb_table_item" "car-items" {
  table_name = aws_dynamodb_table.cars.name
  hash_key   = aws_dynamodb_table.cars.hash_key
  item       = <<EOF
  {
    "Manufacture" : {"S": "Toyota"},
    "Make": {"S": "Corolla"},
    "Year": {"N": "2004"},
    "VIN": {"S": "4Y1SL65848Z411439"}
  }
  EOF
}