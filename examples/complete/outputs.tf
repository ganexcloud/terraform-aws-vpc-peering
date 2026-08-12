output "vpc_peering_connection_id" {
  description = "VPC peering connection ID."
  value       = module.requester.vpc_peering_connection_id
}

output "vpc_peering_connection_accept_status" {
  description = "VPC peering connection accept status."
  value       = module.requester.vpc_peering_connection_accept_status
}
