variable "location" {
  type        = string
  description = "Azure region for AKS and networking"
}

variable "resource_group_name" {
  type        = string
  description = "Resource group for the AKS cluster, VNet, and NAT Gateway"
}

variable "cluster_name" {
  type        = string
  description = "AKS cluster name"
}

variable "node_min_count" {
  type        = number
  description = "Minimum number of nodes for autoscaling"
}

variable "node_max_count" {
  type        = number
  description = "Maximum number of nodes for autoscaling"
}

variable "node_vm_size" {
  type        = string
  description = "VM size: Standard_F4s_v2 (4 vCPU, 8 GB RAM) or Standard_D4s_v5 (General Purpose, 4 vCPU, 16 GB RAM)"
}

