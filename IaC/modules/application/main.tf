resource "terraform_data" "runtime" {
  triggers_replace = [
    local.runtime_env
  ]

  provisioner "local-exec" {
    command     = "bash ${local.deploy_script_path}"
    environment = local.runtime_env
  }

  provisioner "local-exec" {
    when        = destroy
    command     = "bash ${self.input.destroy_script_path}"
    environment = self.input.env
  }

  input = {
    destroy_script_path = local.destroy_script_path
    env                 = local.runtime_env
  }
}