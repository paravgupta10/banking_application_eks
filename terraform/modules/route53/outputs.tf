output "zone_id" {
  description = "Route 53 hosted zone ID for the apex domain."
  value       = try(aws_route53_zone.this[0].zone_id, "")
}

output "name_servers" {
  description = "The 4 Route 53 nameservers to set at GoDaddy (delegation)."
  value       = try(aws_route53_zone.this[0].name_servers, [])
}

output "apex_fqdn" {
  description = "The apex ALIAS record FQDN (empty until create_apex_record = true)."
  value       = try(aws_route53_record.apex[0].fqdn, "")
}
