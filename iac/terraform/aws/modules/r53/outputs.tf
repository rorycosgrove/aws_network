output "private_hosted_zone_id" {
  description = "Route53 private hosted zone ID"
  value       = aws_route53_zone.private.zone_id
}

output "private_hosted_zone_name_servers" {
  description = "Route53 name servers"
  value       = aws_route53_zone.private.name_servers
}
