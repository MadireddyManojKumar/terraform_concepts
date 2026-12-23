resource "aws_route53_record" "roboshop" {
    for_each = var.instances
  zone_id = "Z01055423405K8ZU51PTN"
  name    = "${each.key}.${var.domain_name}"
  type    = "A"
  ttl     = 300
  records = [aws_instance.roboshop[each.key].private_ip]
  
}