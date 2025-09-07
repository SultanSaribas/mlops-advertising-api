terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_container" "ml_prediction" {
  name  = "ml-prediction"
  image = "advertising-prediction:1.0"
  
  ports {
    external = 8002
    internal = 8000
  }
}
