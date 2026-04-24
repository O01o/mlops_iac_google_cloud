resource "google_workflows_workflow" "mlflow_batch" {
  name = "mlops-mlflow-batch"
  service_account = var.sa_email_workflows_workflow_mlflow_resource_controller
  
  source_contents = templatefile("${path.module}/workflow_mlflow_batch.yaml", {
    project_id = var.project_id
    region = var.region
    zone = var.zone
    vpc_id = var.vpc_id
    subnet_id = var.subnet_id
    mlflow_tracker_internal_ip = var.mlflow_tracker_internal_ip
    mlflow_tracker_name = var.mlflow_tracker_name
    mlflow_backend_store_name = var.mlflow_backend_store_name
  })
}

resource "google_workflows_workflow" "mlflow_view" {
  name = "mlops-mlflow-view"
  service_account = var.sa_email_workflows_workflow_mlflow_resource_controller
  
  source_contents = templatefile("${path.module}/workflow_mlflow_view.yaml", {
    project_id = var.project_id
    zone = var.zone
    mlflow_tracker_name = var.mlflow_tracker_name
    mlflow_backend_store_name = var.mlflow_backend_store_name
  })
}



