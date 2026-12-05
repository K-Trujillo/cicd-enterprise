# terraform.tfvars: student A example (jsmith)

student_name = "kris"

# Docker segments. Each becomes jsmith-NAME-net
networks = ["devops", "internal", "web"]

# KVM NAT subnet third octet. Student A uses 50, Student B uses 51.
corp_octet = 50

# services and vms are added in Lessons 4-6
# services = { ... }
# vms      = { ... }

# Phase 3
services = {
  gitea = {
    image   = "gitea/gitea:latest"
    network = "devops"
    ports = [
      { internal = 3000, external = 3000 }
    ]
  }

  # MySQL & Wordpress
  mysql = {
    image   = "mysql:8.0"
    network = "web"
    ports   = [{ internal = 3306, external = 3006 }]
    env = {
      MYSQL_ROOT_PASSWORD = "rootpass"
      MYSQL_DATABASE      = "wordpress"
      MYSQL_USER          = "wpuser"
      MYSQL_PASSWORD      = "wppass"
    }
  }

  wordpress = {
    image   = "wordpress:latest"
    network = "web"
    ports   = [{ internal = 80, external = 3007 }]
    env = {
      WORDPRESS_DB_HOST     = "kris-mysql"
      WORDPRESS_DB_USER     = "wpuser"
      WORDPRESS_DB_PASSWORD = "wppass"
      WORDPRESS_DB_NAME     = "wordpress"
    }
  }

  # The rest of the thingys
  drawio = {
    image   = "jgraph/drawio:latest"
    network = "devops"
    ports = [
      { internal = 8080, external = 3001 }
    ]
  }

  stirlingpdf = {
    image   = "frooodle/s-pdf:latest"
    network = "internal"
    ports = [
      { internal = 8080, external = 3003 }
    ]
  }

  privatebin = {
    image   = "privatebin/nginx-fpm-alpine:latest"
    network = "internal"
    ports = [
      { internal = 8080, external = 3004 }
    ]
  }

  vaultwarden = {
    image   = "vaultwarden/server:latest"
    network = "internal"
    ports = [
      { internal = 80, external = 3002 }
    ]
    env = {
      ADMIN_TOKEN                    = "kris-token"
      I_REALLY_WANT_VOLATILE_STORAGE = true
    }
  }

  # Mine
  docusaurus = {
    image   = "awesometic/docusaurus:latest"
    network = "web"
    ports = [
      { internal = 80, external = 3008 }
    ]
    env = {
      WEBSITE_NAME = "kris-saurus"
      AUTO_UPDATE  = true
      TEMPLATE     = "classic"
      TARGET_UID   = 1000
      TARGET_GID   = 1000
    }
  }

  portainer = {
    image   = "portainer/portainer-ce:latest"
    network = "devops"
    ports = [
      { internal = 9000, external = 3009 }
    ]
  }
}

win_server_image_path = "/opt/images/win2k25.qcow2"

vms = {
  "kris-win-srv" = {
    os = "win-server"
  }
  "kris-win11" = {
    os = "win11"
  }
  "kris-ubuntu-srv" = {
    os        = "ubuntu-server"
    memory_mb = 2048
    vcpu      = 1
  }
}
