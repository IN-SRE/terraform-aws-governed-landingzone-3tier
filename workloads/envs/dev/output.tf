output "vpc_id" {
  value = module.vpc-dev.vpc_id
}

output "vpc_public_subnet_ip" {
  value = module.vpc-dev.nat_public_ips
}
output "subnet_id" {
  value = module.vpc-dev.private_subnets
}


output "dns_zoneid" {
  value = data.aws_route53_zone.my_dns_zone.zone_id

}

output "domainname" {
  value = data.aws_route53_zone.my_dns_zone.name

}
output "autoscaling_group_name" {
  value = module.private_ec2.autoscaling_group_name
}
output "drift_topic_arn" {
  description = "Stored as the DRIFT_SNS_TOPIC_ARN repository secret"
  value       = aws_sns_topic.drift_alerts.arn
}