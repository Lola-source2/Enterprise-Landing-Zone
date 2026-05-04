Enterprise Landing Zone — Azure Hub & Spoke (CAF)

A production-grade, Microsoft Cloud Adoption Framework (CAF) aligned Azure Landing Zone built entirely with Terraform. Designed to demonstrate enterprise platform engineering at scale secure, governed, observable, and cost-managed.



Architecture Overview



## 🚀 Features

| Feature | Description |
|---|---|
| **Hub-Spoke Topology** | Centralised hub with Azure Firewall, VPN Gateway, and Bastion |
| **Azure Firewall** | Policy-based network rule collections controlling all spoke egress |
| **VPN Gateway** | Site-to-site VPN simulating on-premises connectivity |
| **Simulated On-Prem** | Local network gateway + connection resource replicating hybrid connectivity |
| **Spoke VNets** | Finance and Marketing spokes, fully peered with hub, isolated from each other |
| **User Defined Routes** | All spoke traffic force-tunnelled through Azure Firewall |
| **NSGs** | Per-spoke Network Security Groups with Bastion ingress rules |
| **Azure Bastion** | Passwordless, browser-based VM access — no public IPs on VMs |
| **SSH Key Auth** | Passwordless VM login via RSA key pair — no password authentication |
| **Log Analytics** | Centralised workspace with Firewall diagnostics and VM insights |
| **Policy as Code** | Azure Policies enforcing allowed SKUs, regions, and tagging standards |
| **FinOps Budgets** | Subscription-level cost alerts via Azure Cost Management |
| **Remote State** | Terraform state stored in Azure Blob Storage with state locking 

Project Structure

CAF_Hub_Spoke_Hybrid_Connectivity/
│
├── main.tf                          # Root module — orchestrates all child modules
├── variables.tf                     # Root-level input variables
├── outputs.tf                       # Root-level outputs
├── local.tf                         # Locals
├── backend.tf                       # Azure remote state configuration
│
├── modules/
│   ├── Hub/
│   │   ├── Network/                 # Hub VNet, subnets, peering
│   │   ├── Azure_Firewall/          # Firewall, policy, rule collections
│   │   ├── VPN_Gateway/             # VPN Gateway, Local Network Gateway
│   │   ├── Bastion/                 # Azure Bastion host
│   │   └── Log_Analytics/           # Log Analytics Workspace, diagnostics
│   │
│   ├── Spoke/
│   │   ├── spoke_finance/           # Finance VNet, subnets, VMs, NSG, UDR, Peering
│   │   └── spoke_marketing/         # Marketing VNet, subnets, VMs, NSG, UDR, Peering
│   │
│   └── Governance/
│       ├── Policy/                  # Azure Policy definitions and assignments
│       └── FinOps/                  # Budget alerts, cost management
│
└── simulated on-prem/
    └── on-prem                      # Simulated On-Prem



#  Configure the Azure Remote Backend

Before initialising, create the storage account for remote state:


# Create resource group for state storage
az group create --name rg-hub-spoke --location North Europe

# Create storage account
az storage account create \
  --name storagetfstate026 \
  --resource-group rg-hub-spoke \
  --sku Standard_LRS \
  --encryption-services blob

# Create blob container
az storage container create \
  --name tfstate \
  --account-name storagetfstate026container


Update `backend_tfstate.tf` storage account details:

```hcl
terraform {
  backend "azurerm" {
    resource_group_name  = "rg-hub-spoke"
    storage_account_name = "storagetfstate026"
    container_name       = "storagetfstate026container"
    key                  = "modules.tfstate"
  }
}
```