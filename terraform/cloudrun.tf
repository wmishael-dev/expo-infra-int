provider "google" {
  project = "infra-interview-0232"
  region  = "us-central1"
}

resource "google_project_service" "run" {
  service            = "run.googleapis.com"
  disable_on_destroy = false
}

resource "google_cloud_run_v2_service" "app" {
  name     = "interview"
  location = "us-central1"

  template {
    containers {
      image = "us-central1-docker.pkg.dev/infra-interview-0232/interview/server:latest"

      ports {
        container_port = 8000
      }
    }
  }

  depends_on = [google_project_service.run]
}

resource "google_cloud_run_v2_service_iam_member" "public" {
  project  = google_cloud_run_v2_service.app.project
  location = google_cloud_run_v2_service.app.location
  name     = google_cloud_run_v2_service.app.name
  role     = "roles/run.invoker"
  member   = "allUsers"
}

output "url" {
  value = google_cloud_run_v2_service.app.uri
}
