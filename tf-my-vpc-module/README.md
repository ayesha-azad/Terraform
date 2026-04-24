# Terraform VPC Module Example

This is a root module that demonstrates the usage of the custom VPC module for AWS infrastructure provisioning.

## Overview

This Terraform configuration creates a complete VPC infrastructure using a reusable VPC module located in `./module/vpc`. The configuration includes:
- One VPC with CIDR block `10.0.0.0/16`
- One private subnet
- Two public subnets across availability zones
- Internet Gateway for public subnets
- Route table with internet routes for public subnets

## Directory Structure

```
tf-my-vpc-module/
├── root-main.tf          # Main module configuration
├── outputs.tf            # Output definitions
├── module/
│   └── vpc/
│       ├── main.tf       # VPC module resources
│       ├── variables.tf  # VPC module input variables
│       ├── outputs.tf    # VPC module outputs
│       ├── locals.tf     # VPC module local values
│       ├── versions.tf   # VPC module version constraints
│       └── README.md     # VPC module documentation
└── terraform.tfstate     # Terraform state file
```

## Prerequisites

- Terraform >= 1.5.0
- AWS CLI configured with appropriate credentials
- AWS provider >= 5.0

## Configuration

The root module uses the custom VPC module with the following configuration:

### VPC Configuration
- **CIDR Block**: `10.0.0.0/16`
- **Name**: `test-vpc`
- **Region**: `eu-north-1` (configured in the module)

### Subnets Configuration

| Subnet Name | CIDR Block | Type | Availability Zone |
|-------------|------------|------|-------------------|
| private-subnet | 10.0.0.0/24 | Private | eu-north-1a |
| public-subnet-1 | 10.0.2.0/24 | Public | eu-north-1a |
| public-subnet-2 | 10.0.1.0/24 | Public | eu-north-1a |

## Outputs

The following outputs are exported from this root module:

| Output | Type | Description |
|--------|------|-------------|
| `vpc-id` | string | The ID of the VPC created by the module |
| `vpc-cidr` | string | The CIDR block of the VPC |
| `public-subnets` | map | Map of public subnets with their configurations |
| `private-subnets` | map | Map of private subnets with their configurations |
| `internet-gateway-id` | string | The ID of the Internet Gateway (null if no public subnets exist) |
| `route-table-id` | string | The ID of the route table for public subnets (null if no public subnets exist) |

**Example Output Values:**

```
vpc-id = "vpc-0a1b2c3d4e5f6g7h8"
vpc-cidr = "10.0.0.0/16"

public-subnets = {
  "public-subnet-1" = {
    az         = "eu-north-1a"
    cidr_block = "10.0.2.0/24"
    name       = "public-subnet"
    public     = true
  }
  "public-subnet-2" = {
    az         = "eu-north-1a"
    cidr_block = "10.0.1.0/24"
    name       = "public-subnet"
    public     = true
  }
}

private-subnets = {
  "private-subnet" = {
    az         = "eu-north-1a"
    cidr_block = "10.0.0.0/24"
    name       = "private-subnet"
    public     = false
  }
}

internet-gateway-id = "igw-0a1b2c3d4e5f6g7h8"
route-table-id = "rtb-0a1b2c3d4e5f6g7h8"
```

## Usage

### Deploy Infrastructure

```bash
# Initialize Terraform
terraform init

# Review the plan
terraform plan

# Apply the configuration
terraform apply
```

### Access Outputs

After applying the configuration, retrieve the outputs:

```bash
# Get all outputs
terraform output

# Get specific output
terraform output vpc-public-subnets

# Get output value in JSON format
terraform output -json vpc-private-subnets
```

### Modify Configuration

To change the VPC or subnet configuration, edit the `root-main.tf` file:

```hcl
module "my-vpc" {
  source = "./module/vpc"

  vpc-config = {
    cidr_block = "10.0.0.0/16"      # Change VPC CIDR
    name       = "test-vpc"          # Change VPC name
  }

  subnet-config = {
    # Add, modify, or remove subnets here
    "subnet-name" = {
      cidr_block = "10.0.x.0/24"
      name       = "subnet-name"
      az         = "eu-north-1a"
      public     = true/false         # true for public, false for private
    }
  }
}
```

Then run `terraform plan` and `terraform apply` to apply the changes.

## Module Documentation

For detailed information about the VPC module, including all available variables and their validation rules, refer to [module/vpc/README.md](module/vpc/README.md).

## How the VPC Module Works

1. **VPC Creation**: Creates a VPC with the specified CIDR block
2. **Subnet Creation**: Creates all subnets in specified availability zones
3. **Public Subnet Setup**: 
   - Automatically creates an Internet Gateway when public subnets exist
   - Creates a route table with internet route (0.0.0.0/0 → IGW)
   - Associates all public subnets with the route table
4. **Private Subnet Setup**: Creates private subnets without automatic internet routing

## Outputs from Module

The VPC module exports:
- **vpc-id**: The ID of the created VPC
- **vpc-cidr**: The CIDR block of the VPC
- **public-subnet**: Map of public subnets for use in other configurations
- **private-subnet**: Map of private subnets for use in other configurations
- **internet-gateway-id**: The ID of the Internet Gateway (if public subnets exist)
- **route-table-id**: The ID of the route table for public subnets (if public subnets exist)

These are then re-exported by the root module as:
- **vpc-id**: Accessible via `terraform output vpc-id`
- **vpc-cidr**: Accessible via `terraform output vpc-cidr`
- **public-subnets**: Accessible via `terraform output public-subnets`
- **private-subnets**: Accessible via `terraform output private-subnets`
- **internet-gateway-id**: Accessible via `terraform output internet-gateway-id`
- **route-table-id**: Accessible via `terraform output route-table-id`

## Cleanup

To destroy the infrastructure:

```bash
terraform destroy
```

## Notes

- All CIDR blocks must be valid and within the VPC CIDR range
- Public subnets are automatically routed to the Internet Gateway
- Private subnets can be configured for NAT gateway or VPN access separately
- The module supports multiple subnets across different availability zones
- Ensure your availability zones are correct for your AWS region
