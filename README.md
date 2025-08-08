# Terraform Provisioning

This project provisions AWS infrastructure using Terraform to deploy a Redis server with Redis Insight on an EC2 instance.

## Architecture

The infrastructure includes:
- **EC2 Instance**: t3.medium instance running Ubuntu
- **Security Group**: Configured for SSH, Redis, and Redis Insight access
- **Key Pair**: SSH key for secure instance access
- **Docker**: Containerized Redis Stack Server and Redis Insight

## Prerequisites

- AWS CLI configured with appropriate credentials
- Terraform installed (version compatible with AWS provider ~> 5.0)
- SSH key pair generated

## Configuration

### Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `region` | AWS region for deployment | `us-east-1` |
| `amiID` | AMI IDs for different regions | `us-east-1`: ami-020cba7c55df1f615 |
| `zone` | Availability zone | `us-east-1a` |
| `webuser` | SSH user for instance | `ubuntu` |

### Security Groups

The security group allows:
- **SSH (22)**: Access from specific IP (106.219.233.13/32)
- **Redis (6379)**: Open to all IPs (0.0.0.0/0)
- **Redis Insight (5540)**: Open to all IPs (0.0.0.0/0)

## Deployment

1. **Initialize Terraform**:
   ```bash
   terraform init
   ```

2. **Plan the deployment**:
   ```bash
   terraform plan
   ```

3. **Apply the configuration**:
   ```bash
   terraform apply
   ```

## Outputs

After successful deployment, you'll get:
- **Public IP**: External IP address of the EC2 instance
- **Private IP**: Internal IP address of the EC2 instance
- **DNS Hostname**: Public DNS name of the instance

## Services

### Redis Stack Server
- **Port**: 6379
- **Container**: redis/redis-stack-server:latest
- **Access**: Available via public IP on port 6379

### Redis Insight
- **Port**: 5540
- **Container**: redis/redisinsight:latest
- **Access**: Available via public IP on port 5540

## File Structure

```
├── Configuration/
│   └── install.sh          # Docker and Redis installation script
├── instance.tf             # EC2 instance configuration
├── keypair.tf              # SSH key pair setup
├── output.tf               # Output values
├── provider.tf             # AWS provider configuration
├── SecGrp.tf              # Security group rules
├── variables.tf            # Variable definitions
├── Task-3.pem             # Private SSH key
└── Task-3.pem.pub         # Public SSH key
```

## Cleanup

To destroy the infrastructure:
```bash
terraform destroy
```

## Security Notes

- SSH access is restricted to a specific IP address
- Redis and Redis Insight ports are open to all IPs (consider restricting in production)
- Private SSH key is stored locally - ensure proper security measures