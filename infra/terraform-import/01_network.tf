import {
  to = aws_vpc.paylogistics
  id = "vpc-02e028561f9d49430"
}

import {
  to = aws_vpc.securecare
  id = "vpc-06c2e251f79236b4d"
}

import {
  to = aws_subnet.securecare_10_20_2_0
  id = "subnet-0830b31003781e347"
}

import {
  to = aws_subnet.paylogistics_10_0_1_0
  id = "subnet-03c2cc38dc1a0f953"
}

import {
  to = aws_subnet.paylogistics_10_0_0_0
  id = "subnet-075960f9041998fc5"
}

import {
  to = aws_subnet.securecare_10_20_1_0
  id = "subnet-0f1700a0d1ee76817"
}

import {
  to = aws_internet_gateway.paylogistics
  id = "igw-04083daec2a49cdf5"
}



import {
  to = aws_route_table.securecare_b7754b
  id = "rtb-0fb791e38c6b7754b"
}

import {
  to = aws_route_table_association.securecare_10_20_1_0
  id = "subnet-0f1700a0d1ee76817/rtb-0fb791e38c6b7754b"
}

import {
  to = aws_route_table_association.securecare_10_20_2_0
  id = "subnet-0830b31003781e347/rtb-0fb791e38c6b7754b"
}

import {
  to = aws_route_table.paylogistics_43ec58
  id = "rtb-0c77012c6fe43ec58"
}

import {
  to = aws_route_table_association.paylogistics_10_0_1_0
  id = "subnet-03c2cc38dc1a0f953/rtb-0c77012c6fe43ec58"
}

import {
  to = aws_route_table_association.paylogistics_10_0_0_0
  id = "subnet-075960f9041998fc5/rtb-0c77012c6fe43ec58"
}

import {
  to = aws_security_group.securecare_scanner
  id = "sg-09dcfe041a81112a6"
}

import {
  to = aws_security_group.securecare_internal_alb
  id = "sg-05843308e2accc619"
}

import {
  to = aws_security_group.securecare_vpc_endpoints
  id = "sg-04e97d06bbbf42422"
}

import {
  to = aws_security_group.paylogistics_ecs_task_sg
  id = "sg-0dfd1dc605ba9f413"
}

import {
  to = aws_security_group.securecare_lambda
  id = "sg-0d64fff9185d73e93"
}

import {
  to = aws_security_group.paylogistics_alb_sg
  id = "sg-0efdffffd3a5147fa"
}

import {
  to = aws_security_group.securecare_records_service
  id = "sg-01ecbbb107a84500e"
}

import {
  to = aws_vpc_endpoint.dynamodb
  id = "vpce-0fb18d32fde806c31"
}

import {
  to = aws_vpc_endpoint.s3
  id = "vpce-09ee856eb291011ab"
}

import {
  to = aws_vpc_endpoint.ecr_api
  id = "vpce-0f59644b773769f24"
}

import {
  to = aws_vpc_endpoint.ecr_dkr
  id = "vpce-0edc9dc96d7ab720b"
}

import {
  to = aws_vpc_endpoint.logs
  id = "vpce-09c4ba3ebae6f760d"
}

import {
  to = aws_vpc_endpoint.sqs
  id = "vpce-00f687d07e8eb615d"
}

import {
  to = aws_vpc_endpoint.kms
  id = "vpce-08e3c1c07131454c2"
}
