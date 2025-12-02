module "network" {
  source   = "./modules/network"
  vpc_cidr = var.vpc_cidr
}

module "application" {
  source           = "./modules/application"
  vpc_id           = module.network.vpc_id
  public_subnet_id = module.network.public_subnet_id
}

module "database" {
  source             = "./modules/database"
  vpc_id             = module.network.vpc_id
  private_subnet_ids = [
    module.network.private_subnet_az1_id,
    module.network.private_subnet_az2_id
  ]
  app_sg_id   = module.application.web_sg_id
  db_name     = var.db_name
  db_username = var.db_username
  db_password = var.db_password
}
