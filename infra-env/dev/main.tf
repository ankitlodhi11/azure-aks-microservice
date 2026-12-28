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
