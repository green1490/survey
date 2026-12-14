module "formbricks" {
  source = "./modules/node"
  memory = "4GB"
  name = "formbricks"
  network_name = module.bridge.network_name
  storage_name = module.pool.storage_name
  vcpu = "4"
  cloud_init = file("cloud-init/formbricks.yaml")
  fingerprint = module.image.fingerprint
  # static ip
  ipv4 = "172.16.1.100"
  file = {
    path = "files/check-mk-agent_2.5.0-2026.12.09-1_all.deb"
    destination = "/tmp/check-mk-agent_2.5.0-2026.12.09-1_all.deb"
  }
}
