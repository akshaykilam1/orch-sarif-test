variable "name" { type = string }
resource "aws_ssm_parameter" "cfg" {
  name  = "/${var.name}/cfg"
  type  = "String"
  value = "v1"
  tags  = { Owner = "orch-mp-test", Env = "test" }
}
resource "aws_sqs_queue" "q" {
  name = "${var.name}-q"
  tags = { Owner = "orch-mp-test", Env = "test" }
}
