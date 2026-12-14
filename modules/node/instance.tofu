resource "random_uuid" "disk_device" {}

resource "incus_instance" "node" {
  name = var.name
  image = var.fingerprint

  type = "virtual-machine"

  config = {
    "boot.autostart" = true
    "limits.cpu" = var.vcpu
    "limits.memory" = var.memory
    "cloud-init.user-data" = var.cloud_init
  }

  device {
    name = random_uuid.disk_device.result
    type = "disk"

    properties = {
      path = "/"
      pool = var.storage_name
    }
  }

  wait_for {
    type = "agent"
  }

  dynamic "file" {
    for_each = var.file != null ? [1] : []
    content {
      source_path = var.file.path
      target_path = var.file.destination
    }
  }

  dynamic "device" {
    for_each = var.ipv4 != null ? [1] : []
    content {
      name = "eth0"
      type = "nic"

      properties = {
        nictype = "bridged"
        parent = var.network_name
        "ipv4.address" = var.ipv4
      }
    }
  }

  dynamic "device" {
    for_each = var.ipv4 == null ? [1] : []
    content {
      name = "eth0"
      type = "nic"

      properties = {
        nictype = "bridged"
        parent = var.network_name
      }
    }
  }
}
