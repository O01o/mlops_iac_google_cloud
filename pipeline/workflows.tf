resource "google_workflows_workflow" "batch" {
  name = "mlops_workflow_batch"
  service_account = var.sa_email_workflows_workflow_batch
  
  source_contents = file("${path.module}/workflow_healthcheck.yaml")
  /*
  source_contents = templatefile("${path.module}/workflow_batch.yaml", {
    vm_name = "training-batch"
    experiment_name = "example-experiment"
    user_info = {
      email = "user@example.com"
      id = "12345"
    }
  })
  */
}
