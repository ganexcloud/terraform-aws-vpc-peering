# VPC Peering Accepter

Accepts an existing VPC peering request and adds routes from the accepter route tables to the requester VPC.

By default, IPv4 routes are created automatically because `create_ipv4_routes` defaults to `true`. Set `create_ipv4_routes = false` only when the routes will be managed elsewhere.

IPv6 routes are disabled by default. Set `create_ipv6_routes = true` and provide `requester_ipv6_cidr_block` to create IPv6 routes.

## Usage

```hcl
module "vpc_peering_accepter" {
  providers = {
    aws = aws.peer-account
  }

  source                    = "git::https://gitlab.com/ganex-cloud/terraform/terraform-aws-vpc-peering.git///modules/accepter?ref=master"
  vpc_peering_connection_id = module.vpc_peering_requester.vpc_peering_connection_id
  accepter_vpc_id           = "vpc-11111111111111111"
  requester_cidr_block      = module.requester_vpc.vpc_cidr_block
}
```

With the configuration above, the module creates IPv4 routes in the accepter VPC route tables because `create_ipv4_routes` is omitted and its default value is `true`.

To disable IPv4 route creation:

```hcl
module "vpc_peering_accepter" {
  source = "git::https://gitlab.com/ganex-cloud/terraform/terraform-aws-vpc-peering.git///modules/accepter?ref=master"

  vpc_peering_connection_id = module.vpc_peering_requester.vpc_peering_connection_id
  accepter_vpc_id           = "vpc-11111111111111111"
  requester_cidr_block      = module.requester_vpc.vpc_cidr_block
  create_ipv4_routes        = false
}
```

## Inputs

| Name | Description | Type | Default | Required |
| --- | --- | --- | --- | --- |
| `vpc_peering_connection_id` | ID of the VPC peering connection to accept. | `string` | n/a | yes |
| `accepter_vpc_id` | ID of the accepter VPC. | `string` | n/a | yes |
| `requester_cidr_block` | IPv4 CIDR block used as the route destination in accepter route tables. | `string` | n/a | yes |
| `accepter_options` | VPC peering options for the accepter side. | `map(string)` | `{}` | no |
| `accepter_route_table_ids` | Route table IDs to update. When empty, all accepter VPC route tables are updated. | `list(string)` | `[]` | no |
| `accepter_tags` | Tags to assign to the accepter resource. | `map(string)` | `{}` | no |
| `create_ipv4_routes` | Whether to create IPv4 routes in accepter route tables. | `bool` | `true` | no |
| `create_ipv6_routes` | Whether to create IPv6 routes in accepter route tables. | `bool` | `false` | no |
| `requester_ipv4_cidr_block` | Optional requester IPv4 CIDR block value exposed by the module variables. | `string` | `"true"` | no |
| `requester_ipv6_cidr_block` | IPv6 CIDR block used as the route destination in accepter route tables. | `string` | `"false"` | no |
| `auto_accept` | Whether to accept the peering request. | `bool` | `true` | no |

## Outputs

This module does not currently expose outputs.
