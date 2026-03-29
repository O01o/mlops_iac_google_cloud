resource "google_workflows_workflow" "mlflow_resources_controller_workflow" {
  name = "mlops-mlflow-resources-controller-workflow"
  service_account = var.sa_email_workflows_workflow_mlflow_resource_controller
  
  source_contents = templatefile("${path.module}/workflow_healthcheck.yaml", {
    
  })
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
