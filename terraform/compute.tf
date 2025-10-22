resource "google_compute_instance_template" "foobar_template" {
  name_prefix  = "foobar-template-"
  machine_type = var.machine_type

  disk {
    source_image = "ubuntu-os-cloud/ubuntu-2004-lts"
    auto_delete  = true
    boot         = true
  }

  network_interface {
    network    = google_compute_network.foobar_vpc.id
    subnetwork = google_compute_subnetwork.foobar_subnet.id

    access_config {
      // Ephemeral public IP
    }
  }

  metadata = {
    startup-script = <<-EOF
      #!/bin/bash
      apt-get update
      apt-get install -y nginx nodejs npm
      systemctl start nginx
      systemctl enable nginx
    EOF
  }

  tags = ["web-server", "ssh-access"]

  lifecycle {
    create_before_destroy = true
  }
}

resource "google_compute_instance_group_manager" "foobar_igm" {
  name = "foobar-igm"
  zone = var.zone

  version {
    instance_template = google_compute_instance_template.foobar_template.id
  }

  base_instance_name = "foobar-instance"
  target_size        = 2

  named_port {
    name = "http"
    port = 80
  }
}

resource "google_compute_global_address" "foobar_ip" {
  name = "foobar-global-ip"
}

resource "google_compute_health_check" "foobar_health_check" {
  name = "foobar-health-check"

  http_health_check {
    port = 80
    path = "/health"
  }
}

resource "google_compute_backend_service" "foobar_backend" {
  name        = "foobar-backend"
  protocol    = "HTTP"
  timeout_sec = 10

  backend {
    group = google_compute_instance_group_manager.foobar_igm.instance_group
  }

  health_checks = [google_compute_health_check.foobar_health_check.id]
}