# __generated__ by Terraform
# Please review these resources and move them into your main configuration files.

# __generated__ by Terraform from "sg-05843308e2accc619"
resource "aws_security_group" "securecare_internal_alb" {
  description = "Internal load balancer in front of the records service"
  egress = [{
    cidr_blocks      = []
    description      = "Load balancer to records service"
    from_port        = 8080
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "tcp"
    security_groups  = ["sg-01ecbbb107a84500e"]
    self             = false
    to_port          = 8080
  }]
  ingress = [{
    cidr_blocks      = []
    description      = "Only the Lambda security group may call the load balancer"
    from_port        = 80
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "tcp"
    security_groups  = ["sg-0d64fff9185d73e93"]
    self             = false
    to_port          = 80
  }]
  name                   = "securecare-internal-alb"
  name_prefix            = null
  region                 = "eu-west-1"
  revoke_rules_on_delete = null
  tags = {
    ManagedBy = "terraform"
    Name      = "securecare-internal-alb-sg"
    Phase     = "1"
    Project   = "SecureCare"
  }
  tags_all = {
    ManagedBy = "terraform"
    Name      = "securecare-internal-alb-sg"
    Phase     = "1"
    Project   = "SecureCare"
  }
  vpc_id = "vpc-06c2e251f79236b4d"
}

# __generated__ by Terraform from "sg-04e97d06bbbf42422"
resource "aws_security_group" "securecare_vpc_endpoints" {
  description = "Interface endpoints, reachable only from our services"
  egress      = []
  ingress = [{
    cidr_blocks      = []
    description      = "Records service to endpoints"
    from_port        = 443
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "tcp"
    security_groups  = ["sg-01ecbbb107a84500e"]
    self             = false
    to_port          = 443
    }, {
    cidr_blocks      = []
    description      = "Scanner to endpoints"
    from_port        = 443
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "tcp"
    security_groups  = ["sg-09dcfe041a81112a6"]
    self             = false
    to_port          = 443
  }]
  name                   = "securecare-vpc-endpoints"
  name_prefix            = null
  region                 = "eu-west-1"
  revoke_rules_on_delete = null
  tags = {
    ManagedBy = "terraform"
    Name      = "securecare-endpoints-sg"
    Phase     = "1"
    Project   = "SecureCare"
  }
  tags_all = {
    ManagedBy = "terraform"
    Name      = "securecare-endpoints-sg"
    Phase     = "1"
    Project   = "SecureCare"
  }
  vpc_id = "vpc-06c2e251f79236b4d"
}

# __generated__ by Terraform from "sg-09dcfe041a81112a6"
resource "aws_security_group" "securecare_scanner" {
  description = "File scanner tasks (no inbound traffic at all)"
  egress = [{
    cidr_blocks      = []
    description      = "Scanner to AWS service endpoints"
    from_port        = 443
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "tcp"
    security_groups  = ["sg-04e97d06bbbf42422"]
    self             = false
    to_port          = 443
    }, {
    cidr_blocks      = []
    description      = "Scanner to S3 gateway endpoint (uploads, quarantine, image layers)"
    from_port        = 443
    ipv6_cidr_blocks = []
    prefix_list_ids  = ["pl-6da54004"]
    protocol         = "tcp"
    security_groups  = []
    self             = false
    to_port          = 443
  }]
  ingress                = []
  name                   = "securecare-scanner"
  name_prefix            = null
  region                 = "eu-west-1"
  revoke_rules_on_delete = null
  tags = {
    ManagedBy = "terraform"
    Name      = "securecare-scanner-sg"
    Phase     = "1"
    Project   = "SecureCare"
  }
  tags_all = {
    ManagedBy = "terraform"
    Name      = "securecare-scanner-sg"
    Phase     = "1"
    Project   = "SecureCare"
  }
  vpc_id = "vpc-06c2e251f79236b4d"
}

# __generated__ by Terraform
resource "aws_subnet" "paylogistics_10_0_0_0" {
  assign_ipv6_address_on_creation                = false
  availability_zone                              = "eu-west-1a"
  cidr_block                                     = "10.0.0.0/24"
  customer_owned_ipv4_pool                       = null
  enable_dns64                                   = false
  enable_resource_name_dns_a_record_on_launch    = false
  enable_resource_name_dns_aaaa_record_on_launch = false
  ipv4_ipam_pool_id                              = null
  ipv4_netmask_length                            = null
  ipv6_cidr_block                                = null
  ipv6_ipam_pool_id                              = null
  ipv6_native                                    = false
  ipv6_netmask_length                            = null
  map_public_ip_on_launch                        = true
  outpost_arn                                    = null
  private_dns_hostname_type_on_launch            = "ip-name"
  region                                         = "eu-west-1"
  tags = {
    Name = "paylogistics-public-subnet-1"
  }
  tags_all = {
    Name = "paylogistics-public-subnet-1"
  }
  vpc_id = "vpc-02e028561f9d49430"
}

# __generated__ by Terraform
resource "aws_subnet" "securecare_10_20_2_0" {
  assign_ipv6_address_on_creation                = false
  availability_zone                              = "eu-west-1b"
  cidr_block                                     = "10.20.2.0/24"
  customer_owned_ipv4_pool                       = null
  enable_dns64                                   = false
  enable_resource_name_dns_a_record_on_launch    = false
  enable_resource_name_dns_aaaa_record_on_launch = false
  ipv4_ipam_pool_id                              = null
  ipv4_netmask_length                            = null
  ipv6_cidr_block                                = null
  ipv6_ipam_pool_id                              = null
  ipv6_native                                    = false
  ipv6_netmask_length                            = null
  map_public_ip_on_launch                        = false
  outpost_arn                                    = null
  private_dns_hostname_type_on_launch            = "ip-name"
  region                                         = "eu-west-1"
  tags = {
    ManagedBy = "terraform"
    Name      = "securecare-private-eu-west-1b"
    Phase     = "1"
    Project   = "SecureCare"
  }
  tags_all = {
    ManagedBy = "terraform"
    Name      = "securecare-private-eu-west-1b"
    Phase     = "1"
    Project   = "SecureCare"
  }
  vpc_id = "vpc-06c2e251f79236b4d"
}

# __generated__ by Terraform
resource "aws_subnet" "securecare_10_20_1_0" {
  assign_ipv6_address_on_creation                = false
  availability_zone                              = "eu-west-1a"
  cidr_block                                     = "10.20.1.0/24"
  customer_owned_ipv4_pool                       = null
  enable_dns64                                   = false
  enable_resource_name_dns_a_record_on_launch    = false
  enable_resource_name_dns_aaaa_record_on_launch = false
  ipv4_ipam_pool_id                              = null
  ipv4_netmask_length                            = null
  ipv6_cidr_block                                = null
  ipv6_ipam_pool_id                              = null
  ipv6_native                                    = false
  ipv6_netmask_length                            = null
  map_public_ip_on_launch                        = false
  outpost_arn                                    = null
  private_dns_hostname_type_on_launch            = "ip-name"
  region                                         = "eu-west-1"
  tags = {
    ManagedBy = "terraform"
    Name      = "securecare-private-eu-west-1a"
    Phase     = "1"
    Project   = "SecureCare"
  }
  tags_all = {
    ManagedBy = "terraform"
    Name      = "securecare-private-eu-west-1a"
    Phase     = "1"
    Project   = "SecureCare"
  }
  vpc_id = "vpc-06c2e251f79236b4d"
}

# __generated__ by Terraform from "subnet-075960f9041998fc5/rtb-0c77012c6fe43ec58"
resource "aws_route_table_association" "paylogistics_10_0_0_0" {
  gateway_id     = null
  region         = "eu-west-1"
  route_table_id = "rtb-0c77012c6fe43ec58"
  subnet_id      = "subnet-075960f9041998fc5"
}

# __generated__ by Terraform from "sg-0dfd1dc605ba9f413"
resource "aws_security_group" "paylogistics_ecs_task_sg" {
  description = "Allow container traffic only from the ALB"
  egress = [{
    cidr_blocks      = ["0.0.0.0/0"]
    description      = ""
    from_port        = 0
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "-1"
    security_groups  = []
    self             = false
    to_port          = 0
  }]
  ingress = [{
    cidr_blocks      = []
    description      = "Allow application traffic from the ALB"
    from_port        = 80
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "tcp"
    security_groups  = ["sg-0efdffffd3a5147fa"]
    self             = false
    to_port          = 80
  }]
  name                   = "paylogistics-ecs-task-sg"
  name_prefix            = null
  region                 = "eu-west-1"
  revoke_rules_on_delete = null
  tags = {
    Name = "paylogistics-ecs-task-sg"
  }
  tags_all = {
    Name = "paylogistics-ecs-task-sg"
  }
  vpc_id = "vpc-02e028561f9d49430"
}


# __generated__ by Terraform from "sg-0d64fff9185d73e93"
resource "aws_security_group" "securecare_lambda" {
  description = "API Lambda functions that call the records service"
  egress = [{
    cidr_blocks      = []
    description      = "Lambda to internal load balancer"
    from_port        = 80
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "tcp"
    security_groups  = ["sg-05843308e2accc619"]
    self             = false
    to_port          = 80
  }]
  ingress                = []
  name                   = "securecare-lambda"
  name_prefix            = null
  region                 = "eu-west-1"
  revoke_rules_on_delete = null
  tags = {
    ManagedBy = "terraform"
    Name      = "securecare-lambda-sg"
    Phase     = "1"
    Project   = "SecureCare"
  }
  tags_all = {
    ManagedBy = "terraform"
    Name      = "securecare-lambda-sg"
    Phase     = "1"
    Project   = "SecureCare"
  }
  vpc_id = "vpc-06c2e251f79236b4d"
}

# __generated__ by Terraform from "rtb-0fb791e38c6b7754b"
resource "aws_route_table" "securecare_b7754b" {
  propagating_vgws = []
  region           = "eu-west-1"
  route            = []
  tags = {
    ManagedBy = "terraform"
    Name      = "securecare-private"
    Phase     = "1"
    Project   = "SecureCare"
  }
  tags_all = {
    ManagedBy = "terraform"
    Name      = "securecare-private"
    Phase     = "1"
    Project   = "SecureCare"
  }
  vpc_id = "vpc-06c2e251f79236b4d"
}

# __generated__ by Terraform
resource "aws_route_table" "paylogistics_43ec58" {
  propagating_vgws = []
  region           = "eu-west-1"
  route = [{
    carrier_gateway_id         = null
    cidr_block                 = "0.0.0.0/0"
    core_network_arn           = null
    destination_prefix_list_id = null
    egress_only_gateway_id     = null
    gateway_id                 = "igw-04083daec2a49cdf5"
    ipv6_cidr_block            = null
    local_gateway_id           = null
    nat_gateway_id             = null
    network_interface_id       = null
    odb_network_arn            = null
    transit_gateway_id         = null
    vpc_endpoint_id            = null
    vpc_peering_connection_id  = null
  }]
  tags = {
    Name = "paylogistics-public-rt"
  }
  tags_all = {
    Name = "paylogistics-public-rt"
  }
  vpc_id = "vpc-02e028561f9d49430"
}

# __generated__ by Terraform from "subnet-0f1700a0d1ee76817/rtb-0fb791e38c6b7754b"
resource "aws_route_table_association" "securecare_10_20_1_0" {
  gateway_id     = null
  region         = "eu-west-1"
  route_table_id = "rtb-0fb791e38c6b7754b"
  subnet_id      = "subnet-0f1700a0d1ee76817"
}

# __generated__ by Terraform
resource "aws_subnet" "paylogistics_10_0_1_0" {
  assign_ipv6_address_on_creation                = false
  availability_zone                              = "eu-west-1b"
  cidr_block                                     = "10.0.1.0/24"
  customer_owned_ipv4_pool                       = null
  enable_dns64                                   = false
  enable_resource_name_dns_a_record_on_launch    = false
  enable_resource_name_dns_aaaa_record_on_launch = false
  ipv4_ipam_pool_id                              = null
  ipv4_netmask_length                            = null
  ipv6_cidr_block                                = null
  ipv6_ipam_pool_id                              = null
  ipv6_native                                    = false
  ipv6_netmask_length                            = null
  map_public_ip_on_launch                        = true
  outpost_arn                                    = null
  private_dns_hostname_type_on_launch            = "ip-name"
  region                                         = "eu-west-1"
  tags = {
    Name = "paylogistics-public-subnet-2"
  }
  tags_all = {
    Name = "paylogistics-public-subnet-2"
  }
  vpc_id = "vpc-02e028561f9d49430"
}


# __generated__ by Terraform
resource "aws_vpc_endpoint" "ecr_dkr" {
  auto_accept     = null
  ip_address_type = "ipv4"
  policy = jsonencode({
    Statement = [{
      Action    = "*"
      Effect    = "Allow"
      Principal = "*"
      Resource  = "*"
    }]
  })
  private_dns_enabled        = true
  region                     = "eu-west-1"
  resource_configuration_arn = null
  route_table_ids            = []
  security_group_ids         = ["sg-04e97d06bbbf42422"]
  service_name               = "com.amazonaws.eu-west-1.ecr.dkr"
  service_network_arn        = null
  service_region             = "eu-west-1"
  subnet_ids                 = ["subnet-0f1700a0d1ee76817"]
  tags = {
    Name    = "securecare-ecr-dkr-endpoint"
    Phase   = "1"
    Project = "SecureCare"
  }
  tags_all = {
    Name    = "securecare-ecr-dkr-endpoint"
    Phase   = "1"
    Project = "SecureCare"
  }
  vpc_endpoint_type = "Interface"
  vpc_id            = "vpc-06c2e251f79236b4d"
  dns_options {
    dns_record_ip_type                             = "ipv4"
    private_dns_only_for_inbound_resolver_endpoint = false
    private_dns_preference                         = null
  }
  subnet_configuration {
    ipv4      = "10.20.1.226"
    ipv6      = null
    subnet_id = "subnet-0f1700a0d1ee76817"
  }
}

# __generated__ by Terraform from "sg-0efdffffd3a5147fa"
resource "aws_security_group" "paylogistics_alb_sg" {
  description = "Public HTTP ingress for the Application Load Balancer"
  egress = [{
    cidr_blocks      = ["0.0.0.0/0"]
    description      = ""
    from_port        = 0
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "-1"
    security_groups  = []
    self             = false
    to_port          = 0
  }]
  ingress = [{
    cidr_blocks      = ["0.0.0.0/0"]
    description      = "Allow HTTP from the internet"
    from_port        = 80
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "tcp"
    security_groups  = []
    self             = false
    to_port          = 80
  }]
  name                   = "paylogistics-alb-sg"
  name_prefix            = null
  region                 = "eu-west-1"
  revoke_rules_on_delete = null
  tags = {
    Name = "paylogistics-alb-sg"
  }
  tags_all = {
    Name = "paylogistics-alb-sg"
  }
  vpc_id = "vpc-02e028561f9d49430"
}

# __generated__ by Terraform from "igw-04083daec2a49cdf5"
resource "aws_internet_gateway" "paylogistics" {
  region = "eu-west-1"
  tags = {
    Name = "paylogistics-igw"
  }
  tags_all = {
    Name = "paylogistics-igw"
  }
  vpc_id = "vpc-02e028561f9d49430"
}

# __generated__ by Terraform
resource "aws_vpc_endpoint" "dynamodb" {
  auto_accept     = null
  ip_address_type = "ipv4"
  policy = jsonencode({
    Statement = [{
      Action    = "*"
      Effect    = "Allow"
      Principal = "*"
      Resource  = "*"
    }]
    Version = "2008-10-17"
  })
  private_dns_enabled        = false
  region                     = "eu-west-1"
  resource_configuration_arn = null
  route_table_ids            = ["rtb-0fb791e38c6b7754b"]
  security_group_ids         = []
  service_name               = "com.amazonaws.eu-west-1.dynamodb"
  service_network_arn        = null
  service_region             = "eu-west-1"
  subnet_ids                 = []
  tags = {
    ManagedBy = "terraform"
    Name      = "securecare-dynamodb-gateway"
    Phase     = "1"
    Project   = "SecureCare"
  }
  tags_all = {
    ManagedBy = "terraform"
    Name      = "securecare-dynamodb-gateway"
    Phase     = "1"
    Project   = "SecureCare"
  }
  vpc_endpoint_type = "Gateway"
  vpc_id            = "vpc-06c2e251f79236b4d"
  dns_options {
    dns_record_ip_type                             = "service-defined"
    private_dns_only_for_inbound_resolver_endpoint = false
    private_dns_preference                         = null
  }
}

# __generated__ by Terraform from "sg-01ecbbb107a84500e"
resource "aws_security_group" "securecare_records_service" {
  description = "Records service tasks"
  egress = [{
    cidr_blocks      = []
    description      = "Records service to AWS service endpoints"
    from_port        = 443
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "tcp"
    security_groups  = ["sg-04e97d06bbbf42422"]
    self             = false
    to_port          = 443
    }, {
    cidr_blocks      = []
    description      = "Records service to DynamoDB gateway endpoint"
    from_port        = 443
    ipv6_cidr_blocks = []
    prefix_list_ids  = ["pl-6fa54006"]
    protocol         = "tcp"
    security_groups  = []
    self             = false
    to_port          = 443
    }, {
    cidr_blocks      = []
    description      = "Records service to S3 gateway endpoint (image layers)"
    from_port        = 443
    ipv6_cidr_blocks = []
    prefix_list_ids  = ["pl-6da54004"]
    protocol         = "tcp"
    security_groups  = []
    self             = false
    to_port          = 443
  }]
  ingress = [{
    cidr_blocks      = []
    description      = "Only the load balancer may reach the records service"
    from_port        = 8080
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    protocol         = "tcp"
    security_groups  = ["sg-05843308e2accc619"]
    self             = false
    to_port          = 8080
  }]
  name                   = "securecare-records-service"
  name_prefix            = null
  region                 = "eu-west-1"
  revoke_rules_on_delete = null
  tags = {
    ManagedBy = "terraform"
    Name      = "securecare-records-sg"
    Phase     = "1"
    Project   = "SecureCare"
  }
  tags_all = {
    ManagedBy = "terraform"
    Name      = "securecare-records-sg"
    Phase     = "1"
    Project   = "SecureCare"
  }
  vpc_id = "vpc-06c2e251f79236b4d"
}

# __generated__ by Terraform from "subnet-03c2cc38dc1a0f953/rtb-0c77012c6fe43ec58"
resource "aws_route_table_association" "paylogistics_10_0_1_0" {
  gateway_id     = null
  region         = "eu-west-1"
  route_table_id = "rtb-0c77012c6fe43ec58"
  subnet_id      = "subnet-03c2cc38dc1a0f953"
}

# __generated__ by Terraform
resource "aws_vpc_endpoint" "logs" {
  auto_accept     = null
  ip_address_type = "ipv4"
  policy = jsonencode({
    Statement = [{
      Action    = "*"
      Effect    = "Allow"
      Principal = "*"
      Resource  = "*"
    }]
  })
  private_dns_enabled        = true
  region                     = "eu-west-1"
  resource_configuration_arn = null
  route_table_ids            = []
  security_group_ids         = ["sg-04e97d06bbbf42422"]
  service_name               = "com.amazonaws.eu-west-1.logs"
  service_network_arn        = null
  service_region             = "eu-west-1"
  subnet_ids                 = ["subnet-0f1700a0d1ee76817"]
  tags = {
    Name    = "securecare-logs-endpoint"
    Phase   = "1"
    Project = "SecureCare"
  }
  tags_all = {
    Name    = "securecare-logs-endpoint"
    Phase   = "1"
    Project = "SecureCare"
  }
  vpc_endpoint_type = "Interface"
  vpc_id            = "vpc-06c2e251f79236b4d"
  dns_options {
    dns_record_ip_type                             = "ipv4"
    private_dns_only_for_inbound_resolver_endpoint = false
    private_dns_preference                         = null
  }
  subnet_configuration {
    ipv4      = "10.20.1.57"
    ipv6      = null
    subnet_id = "subnet-0f1700a0d1ee76817"
  }
}

# __generated__ by Terraform
resource "aws_vpc_endpoint" "ecr_api" {
  auto_accept     = null
  ip_address_type = "ipv4"
  policy = jsonencode({
    Statement = [{
      Action    = "*"
      Effect    = "Allow"
      Principal = "*"
      Resource  = "*"
    }]
  })
  private_dns_enabled        = true
  region                     = "eu-west-1"
  resource_configuration_arn = null
  route_table_ids            = []
  security_group_ids         = ["sg-04e97d06bbbf42422"]
  service_name               = "com.amazonaws.eu-west-1.ecr.api"
  service_network_arn        = null
  service_region             = "eu-west-1"
  subnet_ids                 = ["subnet-0f1700a0d1ee76817"]
  tags = {
    Name    = "securecare-ecr-api-endpoint"
    Phase   = "1"
    Project = "SecureCare"
  }
  tags_all = {
    Name    = "securecare-ecr-api-endpoint"
    Phase   = "1"
    Project = "SecureCare"
  }
  vpc_endpoint_type = "Interface"
  vpc_id            = "vpc-06c2e251f79236b4d"
  dns_options {
    dns_record_ip_type                             = "ipv4"
    private_dns_only_for_inbound_resolver_endpoint = false
    private_dns_preference                         = null
  }
  subnet_configuration {
    ipv4      = "10.20.1.224"
    ipv6      = null
    subnet_id = "subnet-0f1700a0d1ee76817"
  }
}

# __generated__ by Terraform
resource "aws_vpc_endpoint" "s3" {
  auto_accept     = null
  ip_address_type = "ipv4"
  policy = jsonencode({
    Statement = [{
      Action    = "*"
      Effect    = "Allow"
      Principal = "*"
      Resource  = "*"
    }]
    Version = "2008-10-17"
  })
  private_dns_enabled        = false
  region                     = "eu-west-1"
  resource_configuration_arn = null
  route_table_ids            = ["rtb-0fb791e38c6b7754b"]
  security_group_ids         = []
  service_name               = "com.amazonaws.eu-west-1.s3"
  service_network_arn        = null
  service_region             = "eu-west-1"
  subnet_ids                 = []
  tags = {
    ManagedBy = "terraform"
    Name      = "securecare-s3-gateway"
    Phase     = "1"
    Project   = "SecureCare"
  }
  tags_all = {
    ManagedBy = "terraform"
    Name      = "securecare-s3-gateway"
    Phase     = "1"
    Project   = "SecureCare"
  }
  vpc_endpoint_type = "Gateway"
  vpc_id            = "vpc-06c2e251f79236b4d"
  dns_options {
    dns_record_ip_type                             = "service-defined"
    private_dns_only_for_inbound_resolver_endpoint = false
    private_dns_preference                         = null
  }
}

# __generated__ by Terraform
resource "aws_vpc_endpoint" "kms" {
  auto_accept     = null
  ip_address_type = "ipv4"
  policy = jsonencode({
    Statement = [{
      Action    = "*"
      Effect    = "Allow"
      Principal = "*"
      Resource  = "*"
    }]
  })
  private_dns_enabled        = true
  region                     = "eu-west-1"
  resource_configuration_arn = null
  route_table_ids            = []
  security_group_ids         = ["sg-04e97d06bbbf42422"]
  service_name               = "com.amazonaws.eu-west-1.kms"
  service_network_arn        = null
  service_region             = "eu-west-1"
  subnet_ids                 = ["subnet-0f1700a0d1ee76817"]
  tags = {
    Name    = "securecare-kms-endpoint"
    Phase   = "1"
    Project = "SecureCare"
  }
  tags_all = {
    Name    = "securecare-kms-endpoint"
    Phase   = "1"
    Project = "SecureCare"
  }
  vpc_endpoint_type = "Interface"
  vpc_id            = "vpc-06c2e251f79236b4d"
  dns_options {
    dns_record_ip_type                             = "ipv4"
    private_dns_only_for_inbound_resolver_endpoint = false
    private_dns_preference                         = null
  }
  subnet_configuration {
    ipv4      = "10.20.1.197"
    ipv6      = null
    subnet_id = "subnet-0f1700a0d1ee76817"
  }
}

# __generated__ by Terraform from "subnet-0830b31003781e347/rtb-0fb791e38c6b7754b"
resource "aws_route_table_association" "securecare_10_20_2_0" {
  gateway_id     = null
  region         = "eu-west-1"
  route_table_id = "rtb-0fb791e38c6b7754b"
  subnet_id      = "subnet-0830b31003781e347"
}

# __generated__ by Terraform
resource "aws_vpc" "securecare" {
  assign_generated_ipv6_cidr_block     = false
  cidr_block                           = "10.20.0.0/16"
  enable_dns_hostnames                 = true
  enable_dns_support                   = true
  enable_network_address_usage_metrics = false
  instance_tenancy                     = "default"
  ipv4_ipam_pool_id                    = null
  ipv4_netmask_length                  = null
  ipv6_cidr_block                      = null
  ipv6_cidr_block_network_border_group = null
  ipv6_ipam_pool_id                    = null
  region                               = "eu-west-1"
  tags = {
    ManagedBy = "terraform"
    Name      = "securecare-vpc"
    Phase     = "1"
    Project   = "SecureCare"
  }
  tags_all = {
    ManagedBy = "terraform"
    Name      = "securecare-vpc"
    Phase     = "1"
    Project   = "SecureCare"
  }
}

# __generated__ by Terraform
resource "aws_vpc" "paylogistics" {
  assign_generated_ipv6_cidr_block     = false
  cidr_block                           = "10.0.0.0/16"
  enable_dns_hostnames                 = true
  enable_dns_support                   = true
  enable_network_address_usage_metrics = false
  instance_tenancy                     = "default"
  ipv4_ipam_pool_id                    = null
  ipv4_netmask_length                  = null
  ipv6_cidr_block                      = null
  ipv6_cidr_block_network_border_group = null
  ipv6_ipam_pool_id                    = null
  region                               = "eu-west-1"
  tags = {
    Name = "paylogistics-vpc"
  }
  tags_all = {
    Name = "paylogistics-vpc"
  }
}

# __generated__ by Terraform
resource "aws_vpc_endpoint" "sqs" {
  auto_accept     = null
  ip_address_type = "ipv4"
  policy = jsonencode({
    Statement = [{
      Action    = "*"
      Effect    = "Allow"
      Principal = "*"
      Resource  = "*"
    }]
  })
  private_dns_enabled        = true
  region                     = "eu-west-1"
  resource_configuration_arn = null
  route_table_ids            = []
  security_group_ids         = ["sg-04e97d06bbbf42422"]
  service_name               = "com.amazonaws.eu-west-1.sqs"
  service_network_arn        = null
  service_region             = "eu-west-1"
  subnet_ids                 = ["subnet-0f1700a0d1ee76817"]
  tags = {
    Name    = "securecare-sqs-endpoint"
    Phase   = "1"
    Project = "SecureCare"
  }
  tags_all = {
    Name    = "securecare-sqs-endpoint"
    Phase   = "1"
    Project = "SecureCare"
  }
  vpc_endpoint_type = "Interface"
  vpc_id            = "vpc-06c2e251f79236b4d"
  dns_options {
    dns_record_ip_type                             = "ipv4"
    private_dns_only_for_inbound_resolver_endpoint = false
    private_dns_preference                         = null
  }
  subnet_configuration {
    ipv4      = "10.20.1.67"
    ipv6      = null
    subnet_id = "subnet-0f1700a0d1ee76817"
  }
}
