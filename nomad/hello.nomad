job "hello" {
  datacenters = ["dc1"]
  type        = "service"

  group "hello" {
    count = 1

    task "hello" {
      driver = "docker"

      config {
        image   = "devops-intern-final:latest"
        command = "python"
        args    = ["hello.py"]

        logging {
          type = "json-file"
        }
      }

      resources {
        cpu    = 100 # MHz
        memory = 64  # MB
      }

      service {
        name     = "hello-devops"
        tags     = ["devops-intern-final"]
        provider = "nomad"
      }
    }
  }
}
