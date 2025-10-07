
**`terraform/main.tf`**
```hcl
provider "google" {
  project = "YOUR_PROJECT_ID"
  region  = "us-central1"  # free-tier region
}

resource "google_compute_instance" "demo_vm" {
  name         = "terraform-demo-vm"
  machine_type = "f1-micro"       # free-tier
  zone         = "us-central1-a"  # free-tier zone

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
      size  = 10
    }
  }

  network_interface {
    network = "default"
    access_config {}
  }
}
