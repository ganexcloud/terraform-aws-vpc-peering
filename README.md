# terraform-aws-vpc-peering

Terraform module for AWS VPC peering connections. The package preserves two public entrypoints:

- [`modules/requester`](modules/requester): creates the peering request and requester-side routes.
- [`modules/accepter`](modules/accepter): accepts a peering connection and creates accepter-side routes.

This module requires Terraform 1.6.0 or later and supports AWS provider versions from 5.40.0 up to, but not including, 7.0.0.

## Usage

```hcl
module "peering_requester" {
  source              = "ganexcloud/vpc-peering/aws//modules/requester"
  requester_vpc_id    = var.requester_vpc_id
  accepter_vpc_id     = var.accepter_vpc_id
  accepter_cidr_block = var.accepter_cidr_block
}
```

See [`examples/complete`](examples/complete).

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.6.0 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 5.40.0, < 7.0.0 |

## Providers

No providers.

## Modules

No modules.

## Resources

No resources.

## Inputs

No inputs.

## Outputs

No outputs.
<!-- END_TF_DOCS -->