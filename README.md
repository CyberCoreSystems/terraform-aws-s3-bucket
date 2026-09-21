# AWS S3 Bucket (hardened)

[![IaC Bazaar: live-tested](https://www.iac-bazaar.com/api/artifacts/aws-s3-bucket/badge)](https://www.iac-bazaar.com/catalog/aws-s3-bucket?utm_source=syndication&utm_medium=readme&utm_campaign=artifact)

Private S3 bucket with encryption, versioning, public-access block, and TLS-only policy.

This module was **applied to a real AWS account, verified, and destroyed** on 2026-06-11 - not just `terraform validate`d.

## Usage

```hcl
module "s3_bucket" {
  source  = "registry.terraform.io/CyberCoreSystems/s3-bucket/aws"
  version = "~> 1.0"

  # See variables.tf for the full input contract.
}
```

## Why this module

Every module we publish goes through the same checks before release:

| check | what it means |
|---|---|
| `tofu validate` + `tflint` | it parses and lints clean |
| `checkov` | scanned for insecure defaults |
| **live test** | **really applied to a cloud account, outputs verified, then destroyed** |

That last row is the one most module catalogues skip. A module that has never
been applied has never been proven.

## Provider compatibility

```
aws >= 5.0, < 7.0
```

## More modules

This is one of **673 Terraform modules across 19 cloud platforms** on
IaC Bazaar, 113 of them live-tested:
AWS, Azure, GCP, Oracle OCI, Cloudflare, Akamai, DigitalOcean, Linode, Hetzner,
Vultr, Scaleway, Alibaba, IBM, UpCloud, Civo, Exoscale, OVH, Tencent and Huawei.

Browse the full catalogue at **[www.iac-bazaar.com](https://www.iac-bazaar.com)**, including
production landing zones for AWS, Azure and GCP that have each been live-tested
as a single composed apply.

- Terraform module 1.0.0, live-tested on IaC Bazaar: [AWS S3 Bucket (hardened)](https://www.iac-bazaar.com/catalog/aws-s3-bucket?utm_source=syndication&utm_medium=readme&utm_campaign=artifact)
- How verification works: [https://www.iac-bazaar.com/verified](https://www.iac-bazaar.com/verified)

## Licence

See [LICENSE](./LICENSE).
