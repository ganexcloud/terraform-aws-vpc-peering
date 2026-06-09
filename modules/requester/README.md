# VPC Peering Requester

Creates the VPC peering request from the requester VPC and adds routes from the requester route tables to the accepter VPC.

By default, IPv4 routes are created automatically because `create_ipv4_routes` defaults to `true`. Set `create_ipv4_routes = false` only when the routes will be managed elsewhere.

IPv6 routes are disabled by default. Set `create_ipv6_routes = true` and provide `accepter_ipv6_cidr_block` to create IPv6 routes.

## Usage

```hcl
module "vpc_peering_requester" {
  providers = {
    aws = aws.requester
  }

  source              = "git::https://gitlab.com/ganex-cloud/terraform/terraform-aws-vpc-peering.git///modules/requester?ref=master"
  requester_vpc_id    = module.requester_vpc.vpc_id
  accepter_account_id = "111111111111"
  accepter_region     = "us-east-1"
  accepter_cidr_block = "10.0.0.0/16"
  accepter_vpc_id     = "vpc-11111111111111111"
}
```

With the configuration above, the module creates IPv4 routes in the requester VPC route tables because `create_ipv4_routes` is omitted and its default value is `true`.

To disable IPv4 route creation:

```hcl
module "vpc_peering_requester" {
  source = "git::https://gitlab.com/ganex-cloud/terraform/terraform-aws-vpc-peering.git///modules/requester?ref=master"

  requester_vpc_id    = module.requester_vpc.vpc_id
  accepter_account_id = "111111111111"
  accepter_region     = "us-east-1"
  accepter_cidr_block = "10.0.0.0/16"
  accepter_vpc_id     = "vpc-11111111111111111"
  create_ipv4_routes  = false
}
```

## Inputs

| Name | Description | Type | Default | Required |
| --- | --- | --- | --- | --- |
| `requester_vpc_id` | ID of the requester VPC. | `string` | n/a | yes |
| `accepter_vpc_id` | ID of the accepter VPC. | `string` | n/a | yes |
| `accepter_cidr_block` | IPv4 CIDR block used as the route destination in requester route tables. | `string` | n/a | yes |
| `accepter_account_id` | AWS account ID that owns the accepter VPC. | `string` | `""` | no |
| `accepter_region` | AWS region of the accepter VPC. | `string` | `""` | no |
| `accepter_ipv6_cidr_block` | IPv6 CIDR block used as the route destination in requester route tables. | `string` | `""` | no |
| `requester_options` | VPC peering options for the requester side. | `map(string)` | `{}` | no |
| `requester_route_table_ids` | Route table IDs to update. When empty, all requester VPC route tables are updated. | `list(string)` | `[]` | no |
| `requester_tags` | Tags to assign to the VPC peering connection. | `map(string)` | `{}` | no |
| `create_ipv4_routes` | Whether to create IPv4 routes in requester route tables. | `bool` | `true` | no |
| `create_ipv6_routes` | Whether to create IPv6 routes in requester route tables. | `bool` | `false` | no |
| `auto_accept` | Whether to auto-accept the peering connection when both VPCs are in the same account. | `bool` | `false` | no |

## Outputs

| Name | Description |
| --- | --- |
| `vpc_peering_connection_accept_status` | Status of the VPC peering connection request. |
| `vpc_peering_connection_id` | ID of the VPC peering connection. |
