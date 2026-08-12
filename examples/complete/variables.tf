variable "region" {
  description = "AWS region for the example provider."
  type        = string
}

variable "requester_vpc_id" {
  description = "Requester VPC ID."
  type        = string
}

variable "accepter_vpc_id" {
  description = "Accepter VPC ID."
  type        = string
}

variable "accepter_cidr_block" {
  description = "Accepter VPC CIDR block."
  type        = string
}

variable "requester_cidr_block" {
  description = "Requester VPC CIDR block."
  type        = string
}

variable "requester_ipv6_cidr_block" {
  description = "Requester VPC IPv6 CIDR block."
  type        = string
  default     = ""
}

variable "accepter_ipv6_cidr_block" {
  description = "Accepter VPC IPv6 CIDR block."
  type        = string
  default     = ""
}

variable "requester_route_table_ids" {
  description = "Requester route table IDs."
  type        = list(string)
  default     = []
}

variable "accepter_route_table_ids" {
  description = "Accepter route table IDs."
  type        = list(string)
  default     = []
}

variable "create_ipv6_routes" {
  description = "Whether to create IPv6 routes."
  type        = bool
  default     = false
}

variable "requester_options" {
  description = "Requester peering options."
  type        = map(string)
  default     = {}
}

variable "accepter_options" {
  description = "Accepter peering options."
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "Tags applied to the peering resources."
  type        = map(string)
  default     = {}
}
