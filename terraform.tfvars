# terraform.tfvars: student A example (jsmith)

student_name = "krispt"

# Docker segments. Each becomes jsmith-NAME-net
networks = ["devops", "internal", "web"]

services = {
  "gitea" = {
    image   = "gitea/gitea"
    network = "devops"
    ports   = [{ internal = 3000, external = 5000 }]
  }
  "apache" = {
    image   = "httpd"
    network = "web"
    ports   = [{ internal = 80, external = 5001 }]
  }
}

vms = {
  "YOURNAME-win11" = {
    os          = "win11"
    rdp_port    = 5002
    viewer_port = 5003
    #memory_mb   = 2048
  }
  "YOURNAME-win2025" = {
    os          = "win2025"
    rdp_port    = 5004
    viewer_port = 5005
  }
}
