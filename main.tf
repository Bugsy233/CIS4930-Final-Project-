terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 4.2"
    }
  }
}

provider "docker" {}

# resource for the network 
resource "docker_network" "app_net" {
  name = "flask-redis-net"
}

# resource for the storage for database
resource "docker_volume" "redis_data" {
  name = "redis-data"
}

# docker image for redis
resource "docker_image" "redis" {
  name         = "redis:7-alpine"
  keep_locally = true
}

# docker image for flask 
resource "docker_image" "flask_app" {
  name         = "flask-redis-counter:latest"
  keep_locally = true
  build {
    context = path.module
  }
}

# docker container for redis 
resource "docker_container" "redis" {
  name    = "redis"
  image   = docker_image.redis.image_id
  command = ["redis-server", "--appendonly", "yes"]

  networks_advanced {
    name = docker_network.app_net.name
  }

  volumes {
    volume_name    = docker_volume.redis_data.name
    container_path = "/data"
  }
}

# docker container for flask app 
resource "docker_container" "flask" {
  name  = "flask-app"
  image = docker_image.flask_app.image_id
  env   = ["REDIS_HOST=${docker_container.redis.name}"]

  networks_advanced {
    name = docker_network.app_net.name
  }

  ports {
    internal = 5000
    external = 5000
    ip       = "127.0.0.1"
  }

}


