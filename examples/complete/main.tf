terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.40.0, < 7.0.0"
    }
  }
}

provider "aws" {
  region = var.region
}

module "requester" {
  source                    = "../../modules/requester"
  requester_vpc_id          = var.requester_vpc_id
  accepter_vpc_id           = var.accepter_vpc_id
  accepter_cidr_block       = var.accepter_cidr_block
  requester_route_table_ids = var.requester_route_table_ids
  create_ipv6_routes        = var.create_ipv6_routes
  accepter_ipv6_cidr_block  = var.accepter_ipv6_cidr_block
  requester_options         = var.requester_options
  requester_tags            = var.tags
}

module "accepter" {
  source                    = "../../modules/accepter"
  vpc_peering_connection_id = module.requester.vpc_peering_connection_id
  accepter_vpc_id           = var.accepter_vpc_id
  requester_cidr_block      = var.requester_cidr_block
  accepter_route_table_ids  = var.accepter_route_table_ids
  create_ipv6_routes        = var.create_ipv6_routes
  requester_ipv6_cidr_block = var.requester_ipv6_cidr_block
  accepter_options          = var.accepter_options
  accepter_tags             = var.tags
}
