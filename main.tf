# Root Module for CAF Hub Spoke Hybrid Connectivity



module "vnet" {
  source = "./modules/Hub/vnet"


  tags = local.tags

}


# Module for Azure Firewall
module "azure_firewall" {

  source                        = "./modules/Hub/Azure_Firewall"
  vnet_id                       = module.vnet.vnet_id
  AzureFirewallSubnet           = module.vnet.AzureFirewallSubnet_id
  
  subnet_spoke_finance_prefix   = module.spoke_finance.subnet_spoke_finance_id
  subnet_spoke_marketing_prefix = module.spoke_marketing.subnet_spoke_marketing_id
  on_prem_subnet_prefix         = module.on_prem.on_prem_subnet_id


 

  tags = local.tags



}

# Module for Bastion Host

module "Bastion" {
  source                    = "./modules/Hub/Bastion"
  vnet_id                   = module.vnet.vnet_id
  AzureBastionSubnet        = module.vnet.AzureBastionSubnet_id
  subnet_spoke_marketing_id = module.spoke_marketing.subnet_spoke_marketing_id
  subnet_spoke_finance_id   = module.spoke_finance.subnet_spoke_finance_id
  
  

  tags = local.tags



}


# Module for Log Analytics Workspace

module "log_analytics" {
  source         = "./modules/Hub/Log_Analytics"
  firewall_id    = module.azure_firewall.firewall_id
  vpn_gateway_id = module.vpn_gateway.vpn_gateway_id
  bastion_id     = module.Bastion.bastion_id

  tags = local.tags
}


# Module for VPN Gateway

module "vpn_gateway" {
  source           = "./modules/Hub/VPN_Gateway"
  vnet_id          = module.vnet.vnet_id
  GatewaySubnet    = module.vnet.GatewaySubnet_id
 

  tags = local.tags


}

# module for Spoke Finance


module "spoke_finance" {
  source              = "./modules/Spoke_finance"
  
  firewall_ip_address = module.azure_firewall.firewall_private_ip_id
  public_key          = file("${path.root}/key.pem.pub")
  vnet_id             = module.vnet.vnet_id
  vnet_name           = module.vnet.vnet_name
  resource_group_name = module.vnet.resource_group_name


  tags = local.tags


}

# Module for Spoke Marketing

module "spoke_marketing" {

  source              = "./modules/Spoke_marketing"
  
  firewall_ip_address = module.azure_firewall.firewall_private_ip_id
  public_key          = file("${path.root}/key.pem.pub")
  vnet_id             = module.vnet.vnet_id
  vnet_name           = module.vnet.vnet_name
  resource_group_name = module.vnet.resource_group_name
  tags                = local.tags

}


# Module for policies as code

module "policies_as_code" {

  source                            = "./modules/policies_as_code"
  resource_group_spoke_marketing_id = module.spoke_marketing.resource_group_spoke_marketing_id
  resource_group_spoke_finance_id   = module.spoke_finance.resource_group_spoke_finance_id
  tags                              = local.tags



}


# Module for On-Prem

module "on_prem" {

  source            = "./modules/On_Prem"
  public_key        = file("${path.root}/key.pem.pub")
  FirewallSubnet_id = module.vnet.AzureFirewallSubnet_id
  vpn_gateway_id    = module.vpn_gateway.vpn_gateway_id

  tags = local.tags

}

# Module for FinOps

module "finops" {
  source          = "./modules/finops"
  subscription_id = var.subscription_id
  tags = local.tags
}



