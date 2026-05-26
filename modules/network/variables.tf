variable "resource_group_name" { type = string }
variable "location"            { type = string }
variable "project_name"        { type = string }
variable "vnet_address_space"  { type = string }
variable "subnet_prefix"       { type = string }
variable "allowed_ssh_ips"     { type = list(string) }
variable "tags"                { type = map(string) }
