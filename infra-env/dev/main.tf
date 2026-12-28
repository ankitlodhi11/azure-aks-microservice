module "Resource_group" {
  source = "../../modules/Resource_group"
  rgs    = var.data_rg
}

module "azure_networking" {
  source     = "../../modules/azure_networking"
  vnets      = var.data_vnets
  subnets    = var.data_subnets
  depends_on = [module.Resource_group]
}

module "azure_cluster" {
  source = "../../modules/azure_cluster"
  akscluster = {
    for k, v in var.data_akscluster : k => merge(v, {
      default_node_pool = merge(v.default_node_pool, {
        vnet_subnet_id = module.azure_networking.subnet_ids[v.default_node_pool.subnet_key]
      })
    })
  }
}

module "azure_acr" {
  source     = "../../modules/azure_acr"
  acrs       = var.data_acrs
  depends_on = [module.Resource_group]
}

module "storage_account" {
  source           = "../../modules/storage_account"
  storage_accounts = var.data_storage_accounts
  depends_on       = [module.Resource_group]
}
