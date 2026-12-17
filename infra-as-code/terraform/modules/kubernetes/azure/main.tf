resource "azurerm_kubernetes_cluster" "aks" { 
  name                = "${var.name}"
  location            = "${var.location}"
  resource_group_name = "${var.resource_group}"
  dns_prefix          = "${var.name}"
  kubernetes_version  = "${var.kubernetes_version}"
  workload_identity_enabled = var.workload_identity_enabled
  oidc_issuer_enabled       = var.oidc_issuer_enabled
  azure_policy_enabled      = var.azure_policy_enabled

  default_node_pool {
    name       = "default"
    vm_size    = "${var.vm_size}"
    node_count = "${var.node_count}"
    vnet_subnet_id   = "${var.subnet_id}"
    orchestrator_version = "${var.kubernetes_version}"
  }

  service_principal {
    client_id     = "${var.client_id}"
    client_secret = "${var.client_secret}"
  }

  network_profile {
    network_plugin = "azure"
    service_cidr  = "10.0.3.0/24"
    dns_service_ip = "10.0.3.10"
    # docker_bridge_cidr = "172.17.0.1/16"
    network_policy     = "calico"
    outbound_type = "loadBalancer"
  }

  tags = {
    Environment = "${var.environment}"
  }

}

resource "azurerm_kubernetes_cluster_node_pool" "np" {
  name                  = "togoprod"
  kubernetes_cluster_id = azurerm_kubernetes_cluster.aks.id
  vm_size               = "${var.vm_size}"
  node_count            = var.np_node_count
  vnet_subnet_id = "${var.subnet_id_new}"
  orchestrator_version = "${var.kubernetes_version}"

  tags = {
    Environment = "${var.environment}"
  }
}

resource "azurerm_subnet_network_security_group_association" "aks" {
  subnet_id                 = "${var.subnet_id}"
  network_security_group_id = "${var.network_security_group_id}"
}