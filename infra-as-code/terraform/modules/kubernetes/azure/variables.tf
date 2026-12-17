variable "name" {}
variable "node_count" {}
variable "vm_size" {}
variable "client_id" {}    
variable "client_secret" {}
variable "resource_group" {}
variable "location" {}
variable "environment" {}
variable "ssh_public_key" {}
variable "network_security_group_id"{}
variable "subnet_id"{}
variable "subnet_id_new"{}
variable "kubernetes_version" {}
variable "np_node_count" {
  default = 1
}
variable "oidc_issuer_enabled" {
  default = null
}

variable "workload_identity_enabled" {
  default = null
}

variable "azure_policy_enabled" {
  default = null
}