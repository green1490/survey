module "monitor" {
  source = "./modules/node"
  cloud_init = file("cloud-init/monitor.yaml")
  fingerprint = module.image.fingerprint
  memory = "4GB"
  vcpu = "2"
  name = "monitor"
  ipv4 = "172.16.1.200"
  network_name = module.bridge.network_name
  storage_name = module.pool.storage_name
  file = null
}
