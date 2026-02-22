resource "google_workflows_workflow" "batch" {
  name = "mlops_workflow_batch"
  service_account = var.sa_email_workflows_workflow_batch

  source_contents = templatefile("./workflow_batch.yaml")
}
