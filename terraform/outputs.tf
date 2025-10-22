output "vpc_network_name" {
  description = "Name of the VPC network"
  value       = google_compute_network.foobar_vpc.name
}

output "subnet_name" {
  description = "Name of the subnet"
  value       = google_compute_subnetwork.foobar_subnet.name
}

output "global_ip_address" {
  description = "The global IP address"
  value       = google_compute_global_address.foobar_ip.address
}

output "instance_group_manager_name" {
  description = "Name of the instance group manager"
  value       = google_compute_instance_group_manager.foobar_igm.name
}