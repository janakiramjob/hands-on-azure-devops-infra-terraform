output "nsg_id" {
  value = azurerm_network_security_group.aks_nodes.id
}
output "resource_group_name" {
  value = azurerm_resource_group.aks.name
}

output "vnet_name" {
  value = azurerm_virtual_network.aks.name
}

output "subnet_id" {
  value = azurerm_subnet.aks_nodes.id
}

output "nat_gateway_id" {
  value = azurerm_nat_gateway.aks.id
}

output "nat_gateway_public_ip" {
  value = azurerm_public_ip.nat.ip_address
}

output "cluster_name" {
  value = azurerm_kubernetes_cluster.aks.name
}

output "node_resource_group" {
  value = azurerm_kubernetes_cluster.aks.node_resource_group
}

output "private_fqdn" {
  value = azurerm_kubernetes_cluster.aks.private_fqdn
}

