output "cms_app_key_name" {
  value = module.cms_app.effective_key_name
}

output "fin_app_key_name" {
  value = module.fin_app.effective_key_name
}

output "cms_app_private_key_pem" {
  value     = module.cms_app.generated_private_key_pem
  sensitive = true
}

output "fin_app_private_key_pem" {
  value     = module.fin_app.generated_private_key_pem
  sensitive = true
}

