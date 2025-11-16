This module is going to create the following resources. For HA we are going to get
first 2 AZ.

* VPC
* Internet Gateway associated with VPC
* 2 public Subnets
* 2 private Subnets
* 2 Database Subnets
* Database subnet group
* EIP
* NAT Gateway
* public Route table
* private Route table
* Database Route table
* Routes
* Route table associations with subnets
* Peering Routes (If peering required)
* peering routes in acceptor and requestor route tables

# Inputs

* project_name (Mandatory)  
  User must supply their project name

* env_name (Mandatory)  
  User must supply their environment name

* vpc_cidr (Mandatory)  
  User must supply the VPC CIDR

* enable_dns_hostnames (Optional)  
  Default is true

* common_tags (Optional)  
  User can supply tags in list(string) format

* public_subnet_cidrs (Mandatory)  
  User must supply only 2 valid public subnet CIDRs

* public_subnet_tags (Optional)  
  Default is empty. User can supply tags in list(string) format

* private_subnet_cidrs (Mandatory)  
  User must supply only 2 valid private subnet CIDRs

* private_subnet_tags (Optional)  
  Default is empty. User can supply tags in list(string) format

* database_subnet_cidrs (Mandatory)  
  User must supply only 2 valid database subnet CIDRs

* database_subnet_tags (Optional)  
  Default is empty. User can supply tags in list(string) format

* db_subnet_group_tags (Optional)  
  Default is empty. User can supply tags in list(string) format

* nat_gateway_tags (Optional)  
  Default is empty. User can supply tags in list(string) format

* public_route_table_tags (Optional)  
  Default is empty. User can supply tags in list(string) format

* private_route_table_tags (Optional)  
  Default is empty. User can supply tags in list(string) format

* database_route_table_tags (Optional)  
  Default is empty. User can supply tags in list(string) format

* vpc_peering_required (Optional)  
  Default is false

* vpc_peering_tags (Optional)  
  Default is empty. User can supply tags in list(string) format
