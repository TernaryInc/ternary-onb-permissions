output "module_version" {
  value = "0.1"
}

output "granted_graph_permissions" {
  value = sort(local.graph_permissions)
}
