output "verification_records_by_domain" {
  description = "Map of domain name to forwardemail verification record. Pass individual values to a forwardemail_receiving_domain DNS module."
  value       = local.verification_records_by_domain
}

output "ssm_parameters_version" {
  description = "Opaque hash that changes whenever any SSM parameter managed by this module changes. Use as a trigger to restart services that load config at startup."
  value       = sha256(jsonencode({ for k, p in aws_ssm_parameter.params : k => p.version }))
}

output "ssm_parameter_arns" {
  description = "Map of environment variable name to the ARN of each SSM parameter managed by this module, for passing to ECS task definitions. Additions and removals show up in the same plan."
  value       = { for k, p in aws_ssm_parameter.params : k => p.arn }
}
