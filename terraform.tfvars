# terraform.tfvars: student A example (jsmith)

student_name = "kris"

# Docker segments. Each becomes jsmith-NAME-net
networks = ["devops", "internal", "web"]

services = {
  "gitea" = {
    image   = "gitea/gitea"
    network = "devops"
    ports   = [{ internal = 3000, external = 3000 }]
  }
  "apache" = {
    image   = "httpd"
    network = "web"
    ports   = [{ internal = 80, external = 3001 }]
  }
}

vms = {
  "YOURNAME-win11" = {
    os          = "win11"
    rdp_port    = 3002
    viewer_port = 3003
    #memory_mb   = 2048
  }
  "YOURNAME-win2025" = {
    os          = "win2025"
    rdp_port    = 3004
    viewer_port = 3005
  }
}
