# __generated__ by Terraform
# Please review these resources and move them into your main configuration files.

# __generated__ by Terraform from "arn:aws:ecs:eu-west-1:199329817097:task-definition/securecare-t05-test:1"
resource "aws_ecs_task_definition" "securecare_t05_test" {
  container_definitions = jsonencode([{
    environment      = []
    environmentFiles = []
    essential        = true
    image            = "public.ecr.aws/nginx/nginx:latest"
    mountPoints      = []
    name             = "Main"
    portMappings = [{
      appProtocol   = "http"
      containerPort = 80
      hostPort      = 80
      name          = "main-80-tcp"
      protocol      = "tcp"
    }]
    systemControls = []
    ulimits        = []
    volumesFrom    = []
  }])
  cpu                      = "256"
  enable_fault_injection   = false
  execution_role_arn       = null
  family                   = "securecare-t05-test"
  ipc_mode                 = null
  memory                   = "512"
  network_mode             = "awsvpc"
  pid_mode                 = null
  region                   = "eu-west-1"
  requires_compatibilities = ["FARGATE"]
  skip_destroy             = null
  tags                     = {}
  tags_all                 = {}
  task_role_arn            = null
  track_latest             = false
  runtime_platform {
    cpu_architecture        = "X86_64"
    operating_system_family = "LINUX"
  }
}

# __generated__ by Terraform from "arn:aws:ecs:eu-west-1:199329817097:task-definition/securecare-scanner:2"
resource "aws_ecs_task_definition" "securecare_scanner" {
  container_definitions = jsonencode([{
    environment = [{
      name  = "AWS_REGION"
      value = "eu-west-1"
      }, {
      name  = "CLEAN_BUCKET"
      value = "securecare-clean-199329817097"
      }, {
      name  = "MAX_BYTES"
      value = "26214400"
      }, {
      name  = "QUARANTINE_BUCKET"
      value = "securecare-quarantine-199329817097"
      }, {
      name  = "QUEUE_URL"
      value = "https://sqs.eu-west-1.amazonaws.com/199329817097/securecare-scan"
      }, {
      name  = "UPLOADS_BUCKET"
      value = "securecare-uploads-199329817097"
    }]
    essential = true
    healthCheck = {
      command     = ["CMD", "python", "-m", "scanner.healthcheck"]
      interval    = 30
      retries     = 3
      startPeriod = 300
      timeout     = 5
    }
    image = "199329817097.dkr.ecr.eu-west-1.amazonaws.com/securecare-scanner:dev"
    linuxParameters = {
      capabilities = {
        add  = []
        drop = ["ALL"]
      }
    }
    logConfiguration = {
      logDriver = "awslogs"
      options = {
        awslogs-group         = "/securecare/scanner"
        awslogs-region        = "eu-west-1"
        awslogs-stream-prefix = "scanner"
      }
    }
    mountPoints = [{
      containerPath = "/tmp"
      readOnly      = false
      sourceVolume  = "scratch"
    }]
    name                   = "scanner"
    portMappings           = []
    readonlyRootFilesystem = true
    systemControls         = []
    user                   = "10001:10001"
    volumesFrom            = []
  }])
  cpu                      = "512"
  enable_fault_injection   = false
  execution_role_arn       = "arn:aws:iam::199329817097:role/securecare-scanner-execution"
  family                   = "securecare-scanner"
  ipc_mode                 = null
  memory                   = "2048"
  network_mode             = "awsvpc"
  pid_mode                 = null
  region                   = "eu-west-1"
  requires_compatibilities = ["FARGATE"]
  skip_destroy             = null
  tags                     = {}
  tags_all                 = {}
  task_role_arn            = "arn:aws:iam::199329817097:role/securecare-scanner-task"
  track_latest             = false
  runtime_platform {
    cpu_architecture        = "X86_64"
    operating_system_family = "LINUX"
  }
  volume {
    configure_at_launch = false
    host_path           = null
    name                = "scratch"
  }
}

# __generated__ by Terraform from "arn:aws:ecs:eu-west-1:199329817097:task-definition/securecare-records:7"
resource "aws_ecs_task_definition" "securecare_records" {
  container_definitions = jsonencode([{
    environment = [{
      name  = "ASSIGNMENTS_TABLE"
      value = "securecare-assignments"
      }, {
      name  = "AUDIT_TABLE"
      value = "securecare-audit"
      }, {
      name  = "AWS_REGION"
      value = "eu-west-1"
      }, {
      name  = "RECORDS_TABLE"
      value = "securecare-visit-notes"
    }]
    essential = true
    healthCheck = {
      command     = ["CMD", "python", "-c", "import urllib.request,sys; sys.exit(0 if urllib.request.urlopen('http://127.0.0.1:8080/health', timeout=3).status == 200 else 1)"]
      interval    = 30
      retries     = 3
      startPeriod = 20
      timeout     = 5
    }
    image = "199329817097.dkr.ecr.eu-west-1.amazonaws.com/securecare-records:dev"
    linuxParameters = {
      capabilities = {
        add  = []
        drop = ["ALL"]
      }
    }
    logConfiguration = {
      logDriver = "awslogs"
      options = {
        awslogs-group         = "/securecare/records"
        awslogs-region        = "eu-west-1"
        awslogs-stream-prefix = "records"
      }
    }
    mountPoints = []
    name        = "records"
    portMappings = [{
      containerPort = 8080
      hostPort      = 8080
      protocol      = "tcp"
    }]
    readonlyRootFilesystem = true
    secrets = [{
      name      = "INTERNAL_TOKEN"
      valueFrom = "arn:aws:secretsmanager:eu-west-1:199329817097:secret:securecare/records/internal-token-gP6oU8"
    }]
    systemControls = []
    user           = "10001:10001"
    volumesFrom    = []
  }])
  cpu                      = "256"
  enable_fault_injection   = false
  execution_role_arn       = "arn:aws:iam::199329817097:role/securecare-records-execution"
  family                   = "securecare-records"
  ipc_mode                 = null
  memory                   = "512"
  network_mode             = "awsvpc"
  pid_mode                 = null
  region                   = "eu-west-1"
  requires_compatibilities = ["FARGATE"]
  skip_destroy             = null
  tags = {
    ManagedBy = "terraform"
    Phase     = "1"
    Project   = "SecureCare"
  }
  tags_all = {
    ManagedBy = "terraform"
    Phase     = "1"
    Project   = "SecureCare"
  }
  task_role_arn = "arn:aws:iam::199329817097:role/securecare-records-task"
  track_latest  = false
  runtime_platform {
    cpu_architecture        = "X86_64"
    operating_system_family = "LINUX"
  }
}
