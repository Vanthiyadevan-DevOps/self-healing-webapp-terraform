locals {
  common_tags = {
    Project     = var.project
    Owner       = var.owner
    Maintainer  = var.maintainer
    Environment = var.environment
  }
}


# module VPC
module "vpc" {
  source      = "./modules/vpc"
  tags        = local.common_tags
  region      = var.region
  project     = var.project
  environment = var.environment
}

# module Subnet
module "subnet" {
  source      = "./modules/subnet"
  vpc_id      = module.vpc.vpc_id
  tags        = local.common_tags
  project     = var.project
  environment = var.environment
}

# module Internet Gateway (IGW)
module "igw" {
  source      = "./modules/igw"
  vpc_id      = module.vpc.vpc_id
  tags        = local.common_tags
  region      = var.region
  project     = var.project
  environment = var.environment
}

# module Route Table (RT)
module "route_table" {
  source      = "./modules/route_table"
  vpc_id      = module.vpc.vpc_id
  gateway_id  = module.igw.gateway_id
  subnet_ids  = module.subnet.subnet_ids
  tags        = local.common_tags
  region      = var.region
  project     = var.project
  environment = var.environment
}

# module security group (SG)
module "security_grp" {
  source      = "./modules/security_grp"
  vpc_id      = module.vpc.vpc_id
  tags        = local.common_tags
  region      = var.region
  project     = var.project
  environment = var.environment
  my_ip       = var.my_ip
}

# module Launch Template (LT)
module "launch_template" {
  source                = "./modules/launch_template"
  tags                  = local.common_tags
  region                = var.region
  project               = var.project
  environment           = var.environment
  key_name              = var.key_name
  security_grp_id       = module.security_grp.instance_sg_id
  instance_profile_name = module.iam.instance_profile_name
}

# module Target Group (TG)
module "target_group" {
  source      = "./modules/target_group"
  tags        = local.common_tags
  vpc_id      = module.vpc.vpc_id
  region      = var.region
  project     = var.project
  environment = var.environment
}

# module Load Balancer
module "load_balancer" {
  source                = "./modules/alb"
  vpc_id                = module.vpc.vpc_id
  subnet_ids            = values(module.subnet.subnet_ids)
  target_id             = module.target_group.target_id
  tg_arn                = module.target_group.tg_arn
  alb_security_grp_ids  = module.security_grp.alb_sg_id
  tags                  = local.common_tags
  region                = var.region
  project               = var.project
  environment           = var.environment
  alb_access_log_bucket = module.bucket.alb_access_log_bucket_name
  acm_cert_arn          = module.certificate.issued_cert_arn
}

# module Auto Scaling
module "auto_scaling" {
  source                  = "./modules/asg"
  tg_arn                  = module.target_group.tg_arn
  subnet_ids              = values(module.subnet.subnet_ids)
  launch_template_id      = module.launch_template.launch_template_id
  launch_template_version = module.launch_template.launch_template_version
  # launch_template_name    = module.launch_template.launch_template_name
  region      = var.region
  project     = var.project
  environment = var.environment
  # lb_arn_suffix = module.load_balancer.lb_arn_suffix
  # lb_tg_grp_arn_suffix = module.target_group.lb_tg_grp_arn_suffix
  topic_arn = module.notification.topic_arn
}

# module iam role and policies
module "iam" {
  source      = "./modules/iam"
  tags        = local.common_tags
  region      = var.region
  project     = var.project
  environment = var.environment
}

# Bucket
module "bucket" {
  source      = "./modules/s3"
  tags        = local.common_tags
  region      = var.region
  project     = var.project
  environment = var.environment
}

# acm certificate
module "certificate" {
  source       = "./modules/acm"
  root_domain  = var.root_domain
  sub_domain   = var.sub_domain
  host_zone_id = module.dns_host.host_zone_id
  tags         = local.common_tags
  region       = var.region
  project      = var.project
  environment  = var.environment
}

# module sns
module "notification" {
  source             = "./modules/sns"
  tags               = local.common_tags
  region             = var.region
  project            = var.project
  environment        = var.environment
  sns_email_endpoint = var.sns_email_endpoint
}

# module cloudwatch
module "cloudwatch" {
  source   = "./modules/cloudwatch"
  asg_name = module.auto_scaling.asg_name
  # scale_out_policy_arn = module.auto_scaling.scale_out_policy_arn
  # scale_in_policy_arn  = module.auto_scaling.scale_in_policy_arn
  topic_arn           = module.notification.topic_arn
  tags                = local.common_tags
  region              = var.region
  project             = var.project
  environment         = var.environment
  step_out_policy_arn = module.auto_scaling.step_out_policy_arn
  step_in_policy_arn  = module.auto_scaling.step_in_policy_arn
}

# module route53
module "dns_host" {
  source          = "./modules/route53"
  zone_name       = var.root_domain
  tags            = local.common_tags
  region          = var.region
  project         = var.project
  environment     = var.environment
  subdomain_fqdn  = "${var.sub_domain}.${var.root_domain}"
  alb_dns_address = module.load_balancer.alb_dns_address
  alb_zone_id     = module.load_balancer.alb_zone_id
}
