variable "subscription_id" {
    description = "Azure subscription ID"
    type        = string
    default     = "****"
}

variable "resource_group_location" {
    description = "Azure region where resorucer will be deployed"
    type        = string
    default     = "France Central"
}

variable "vm_size" {
    type = string
    description = "Size of the VM"
    default = "Standard_B2ats_v2" #2 vCPU, 1 GiB RAM
}

variable "node_count" {
  type        = number
  description = "The initial quantity of nodes for the node pool."
  default     = 1
}

variable "aks_vm_size" {
    type = string
    description = "Size of the AKS VMs"
    default = "Standard_B4ls_v2" #4 vCPU, 8 GiB RAM
}