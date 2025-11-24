# Spark4 Project - Modular Terraform Infrastructure

This project creates AWS infrastructure for Spark analytics using a modular Terraform approach.

## Architecture

The infrastructure includes:
- **VPC** with public subnet and internet gateway
- **EC2 instance** (t2.xlarge) for Spark processing
- **Security group** allowing all traffic (for development)

## Modules

- `networking/` - VPC, subnet, internet gateway, and routing
- `security/` - Security groups and access control
- `compute/` - EC2 instance configuration

## Usage

1. **Initialize Terraform:**
   ```bash
   terraform init
   ```

2. **Create terraform.tfvars:**
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   # Edit terraform.tfvars with your values
   ```

3. **Plan deployment:**
   ```bash
   terraform plan
   ```

4. **Deploy infrastructure:**
   ```bash
   terraform apply
   ```

5. **Destroy infrastructure:**
   ```bash
   terraform destroy
   ```

## Configuration

Key variables in `terraform.tfvars`:
- `aws_region` - AWS region (default: us-east-2)
- `project_name` - Project identifier (default: spark4)
- `instance_type` - EC2 instance type (default: t2.xlarge)
- `key_name` - EC2 key pair name
- `root_volume_size` - Root volume size in GB (default: 96)

## Outputs

After deployment, you'll get:
- VPC and subnet IDs
- EC2 instance ID and public IP
- Security group ID

## Code Structure

The project includes Spark/Hive analytics code in the `Code/` directory:
- SQL scripts for data processing
- Scala code for customer demographics
- Hive queries for analytics
- Docker configurations for Spark/Hive dependencies