# PayOps Infrastructure

Terraform infrastructure-as-code for the [PayOps platform](https://github.com/elvin-builds/payops-app). Provisions all Azure resources needed to run PayOps in a production-like environment.

![Terraform](https://img.shields.io/badge/Terraform-1.x-844FBA?logo=terraform&logoColor=white)
![Azure](https://img.shields.io/badge/Microsoft_Azure-0078D4?logo=microsoftazure&logoColor=white)

## Architecture

```
Azure Subscription
├── Resource Group: payops-rg
├── AKS Cluster (modules/aks)
│   └── Runs: PayOps microservices via Helm
├── Azure Container Registry (modules/acr)
│   └── Stores: Docker images for all services
├── PostgreSQL Flexible Server (modules/postgres)
│   └── Database: payops
├── Key Vault (modules/keyvault)
│   └── Secrets: DB passwords, JWT secrets
└── Virtual Network (modules/network)
    └── Subnets: AKS, PostgreSQL, private endpoints
```

## Modules

| Module | Purpose |
|--------|---------|
| `modules/aks` | Azure Kubernetes Service cluster |
| `modules/acr` | Azure Container Registry |
| `modules/postgres` | PostgreSQL Flexible Server with private networking |
| `modules/keyvault` | Azure Key Vault for secrets management |
| `modules/network` | VNet, subnets, NSGs |

## Prerequisites

- [Terraform](https://www.terraform.io/downloads) >= 1.5
- [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli) authenticated (`az login`)
- An Azure subscription

## Quick Start

```bash
cd environments/dev

# Initialize Terraform
terraform init

# Review the plan
terraform plan

# Apply (creates all Azure resources)
terraform apply

# Get AKS credentials for kubectl
az aks get-credentials --resource-group payops-rg --name payops-aks
```

## Environment Structure

```
environments/
└── dev/
    ├── main.tf          # Root module — calls all child modules
    ├── variables.tf     # Input variables
    ├── outputs.tf       # Outputs (ACR login server, AKS fqdn, etc.)
    ├── providers.tf     # Azure provider config
    ├── backend.tf       # Remote state backend (Azure Storage)
    └── terraform.tfvars.example  # Variable values template
```

## Configuration

Copy the example vars file and fill in your values:

```bash
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars with your subscription ID, location, etc.
```

## Connecting to PayOps App

After infrastructure is provisioned, deploy the application:

```bash
# Build and push images to ACR
az acr login --name <acr-name>
docker build -t <acr-login-server>/auth-service:latest ./services/auth-service
docker push <acr-login-server>/auth-service:latest
# ... repeat for each service

# Deploy with Helm
helm upgrade --install payops ./helm/payops \
  --namespace payops-dev \
  --create-namespace \
  --set global.imageTag=latest
```

## Teardown

```bash
terraform destroy
```

## Related Repos

- [payops-app](https://github.com/elvin-builds/payops-app) — Application code and Docker images
- [aks-pipeline](https://github.com/elvin-builds/aks-pipeline) — CI/CD pipeline reference

---

*Part of the [PayOps](https://github.com/elvin-builds/payops-app) DevOps portfolio project.*
