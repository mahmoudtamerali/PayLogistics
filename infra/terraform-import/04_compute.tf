import {
  to = aws_lb.paylogistics_alb
  id = "arn:aws:elasticloadbalancing:eu-west-1:199329817097:loadbalancer/app/paylogistics-alb/c4d406cdc9d279a5"
}

import {
  to = aws_lb_target_group.paylogistics_alb_tg
  id = "arn:aws:elasticloadbalancing:eu-west-1:199329817097:targetgroup/paylogistics-alb-tg/e1df3addbb5e7971"
}

import {
  to = aws_lb_listener.paylogistics
  id = "arn:aws:elasticloadbalancing:eu-west-1:199329817097:listener/app/paylogistics-alb/c4d406cdc9d279a5/97481807b82d80c6"
}

import {
  to = aws_ecs_cluster.paylogistics_ecs_cluster
  id = "paylogistics-ecs-cluster"
}

import {
  to = aws_ecs_cluster.securecare
  id = "securecare"
}

import {
  to = aws_ecs_service.paylogistics_ecs_service
  id = "paylogistics-ecs-cluster/paylogistics-ecs-service"
}

import {
  to = aws_ecs_service.securecare_scanner
  id = "securecare/securecare-scanner"
}

import {
  to = aws_lambda_function.securecare_export
  id = "securecare-export"
}

import {
  to = aws_lambda_function.securecare_visit_notes
  id = "securecare-visit-notes"
}

import {
  to = aws_lambda_function.securecare_patients
  id = "securecare-patients"
}

import {
  to = aws_lambda_function.securecare_appointments
  id = "securecare-appointments"
}

import {
  to = aws_lambda_function.securecare_erase
  id = "securecare-erase"
}

import {
  to = aws_lambda_function.securecare_cognito_sync
  id = "securecare-cognito-sync"
}

import {
  to = aws_lambda_function.securecare_incident
  id = "securecare-incident"
}

import {
  to = aws_lambda_function.securecare_files
  id = "securecare-files"
}

import {
  to = aws_lambda_function.securecare_assignments
  id = "securecare-assignments"
}

import {
  to = aws_lambda_function.securecare_audit
  id = "securecare-audit"
}
