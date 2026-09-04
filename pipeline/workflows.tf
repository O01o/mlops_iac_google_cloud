# ----------------------------------------------------------
# Workflows for Preprocessor Batch
# ----------------------------------------------------------

resource "google_workflows_workflow" "publish_preprocessor_params" {
  name = "mlops-publish-preprocessor-params"
  service_account = var.sa_email_workflows_workflow_mlflow_resource_controller
  
  source_contents = templatefile("${path.module}/workflow_publish_params.yaml", {
    project_id = var.project_id
    topic = google_pubsub_topic.preprocessor_topic.name
  })
}

resource "google_workflows_workflow" "preprocessor_batch" {
  name = "mlops-preprocessor-batch"
  service_account = var.sa_email_workflows_workflow_mlflow_resource_controller
  
  source_contents = templatefile("${path.module}/workflow_preprocessor_batch.yaml", {
    project_id = var.project_id
    exclusive_lock_topic = google_pubsub_topic.exclusive_lock_topic.name
    preprocessor_topic = google_pubsub_topic.preprocessor_topic.name
  })
}


# ----------------------------------------------------------
# Workflows for Train Batch
# ----------------------------------------------------------

resource "google_workflows_workflow" "publish_train_params" {
  name = "mlops-publish-train-params"
  service_account = var.sa_email_workflows_workflow_mlflow_resource_controller
  
  source_contents = templatefile("${path.module}/workflow_publish_params.yaml", {
    project_id = var.project_id
    topic = google_pubsub_topic.train_topic.name
  })
}

resource "google_workflows_workflow" "train_batch" {
  name = "mlops-train-batch"
  service_account = var.sa_email_workflows_workflow_mlflow_resource_controller
  
  source_contents = templatefile("${path.module}/workflow_train_batch.yaml", {
    project_id = var.project_id
    region = var.region
    zone = var.zone
    vpc_id = var.vpc_id
    subnet_id = var.subnet_id
    mlflow_tracking_uri = var.mlflow_tracking_uri
    exclusive_lock_topic = google_pubsub_topic.exclusive_lock_topic.name
    train_topic = google_pubsub_topic.train_topic.name
    exclusive_lock_message = "exclusive_lock"
  })
}
