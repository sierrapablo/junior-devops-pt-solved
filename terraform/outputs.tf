# output "public_ip" {
#   value = module.ec2.public_ip
# }

# output "private_ip" {
#   value = module.ec2.private_ip
# }

# output "id" {
#   value = module.ec2.id
# }

# output "instance_state" {
#   value = module.ec2.instance_state
# }

output "ec2_mock_values" {
  value = merge({}, null_resource.ec2_mock.triggers)
}
