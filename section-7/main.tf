resource "aws_iam_user" "admin-user"{
    name = "lucy"
    tags = {
        Descripton = "Technical Team Leader"
    }
}