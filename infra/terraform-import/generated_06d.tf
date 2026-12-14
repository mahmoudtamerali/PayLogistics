# __generated__ by Terraform
# Please review these resources and move them into your main configuration files.

# __generated__ by Terraform from "h3e3y51de3/cahpn7/GET"
resource "aws_api_gateway_method" "api_clinicians_get" {
  api_key_required     = false
  authorization        = "COGNITO_USER_POOLS"
  authorization_scopes = []
  authorizer_id        = "vij8oi"
  http_method          = "GET"
  operation_name       = "get_appointments_api_clinicians"
  region               = "eu-west-1"
  request_models       = {}
  request_parameters   = {}
  request_validator_id = "o1jd7m"
  resource_id          = "cahpn7"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/us25ig/POST"
resource "aws_api_gateway_method" "api_files_upload_url_post" {
  api_key_required     = false
  authorization        = "COGNITO_USER_POOLS"
  authorization_scopes = []
  authorizer_id        = "vij8oi"
  http_method          = "POST"
  operation_name       = "post_files_api_files_upload-url"
  region               = "eu-west-1"
  request_models = {
    "application/json" = "RequestUpload"
  }
  request_parameters   = {}
  request_validator_id = "o1jd7m"
  resource_id          = "us25ig"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/ep95lq/OPTIONS/200"
resource "aws_api_gateway_integration_response" "api_requests_request_id__options_200" {
  content_handling = null
  http_method      = "OPTIONS"
  region           = "eu-west-1"
  resource_id      = "ep95lq"
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = "'Content-Type,Authorization'"
    "method.response.header.Access-Control-Allow-Methods" = "'GET,POST,PATCH,DELETE,OPTIONS'"
    "method.response.header.Access-Control-Allow-Origin"  = "'https://outship.me'"
    "method.response.header.Cache-Control"                = "'no-store'"
    "method.response.header.Vary"                         = "'Origin'"
  }
  response_templates = {
    "application/json" = ""
  }
  rest_api_id       = "h3e3y51de3"
  selection_pattern = null
  status_code       = "200"
}

# __generated__ by Terraform from "h3e3y51de3/194l4t/GET/401"
resource "aws_api_gateway_method_response" "api_export_get_401" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "194l4t"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "401"
}

# __generated__ by Terraform from "h3e3y51de3/4ahapg/DELETE"
resource "aws_api_gateway_method" "api_assignments_patient_id__delete" {
  api_key_required     = false
  authorization        = "COGNITO_USER_POOLS"
  authorization_scopes = []
  authorizer_id        = "vij8oi"
  http_method          = "DELETE"
  operation_name       = "delete_assignments_api_assignments_patient_id"
  region               = "eu-west-1"
  request_models       = {}
  request_parameters = {
    "method.request.path.patient_id"          = true
    "method.request.querystring.clinician_id" = false
  }
  request_validator_id = "o1jd7m"
  resource_id          = "4ahapg"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/9ic3cw/OPTIONS"
resource "aws_api_gateway_method" "api_assignments_options" {
  api_key_required     = false
  authorization        = "NONE"
  authorization_scopes = []
  authorizer_id        = null
  http_method          = "OPTIONS"
  operation_name       = null
  region               = "eu-west-1"
  request_models       = {}
  request_parameters   = {}
  request_validator_id = null
  resource_id          = "9ic3cw"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/y117ym/GET/500"
resource "aws_api_gateway_method_response" "api_patients_me_get_500" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "y117ym"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "500"
}

# __generated__ by Terraform from "h3e3y51de3/cahpn7/OPTIONS"
resource "aws_api_gateway_method" "api_clinicians_options" {
  api_key_required     = false
  authorization        = "NONE"
  authorization_scopes = []
  authorizer_id        = null
  http_method          = "OPTIONS"
  operation_name       = null
  region               = "eu-west-1"
  request_models       = {}
  request_parameters   = {}
  request_validator_id = null
  resource_id          = "cahpn7"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/gg9rui/GET"
resource "aws_api_gateway_integration" "api_files_fileid_download_url_get" {
  cache_key_parameters    = []
  cache_namespace         = "6mvnjh"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "GET"
  integration_http_method = "POST"
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates       = {}
  resource_id             = "gg9rui"
  response_transfer_mode  = "BUFFERED"
  rest_api_id             = "h3e3y51de3"
  timeout_milliseconds    = 29000
  type                    = "AWS_PROXY"
  uri                     = "arn:aws:apigateway:eu-west-1:lambda:path/2015-03-31/functions/arn:aws:lambda:eu-west-1:199329817097:function:securecare-files/invocations"
}

# __generated__ by Terraform from "h3e3y51de3/UpdatePatientProfile"
resource "aws_api_gateway_model" "updatepatientprofile" {
  content_type = "application/json"
  description  = null
  name         = "UpdatePatientProfile"
  region       = "eu-west-1"
  rest_api_id  = "h3e3y51de3"
  schema = jsonencode({
    properties = {
      email = {
        maxLength = 254
        minLength = 3
        type      = "string"
      }
      fullName = {
        maxLength = 150
        minLength = 1
        type      = "string"
      }
      phone = {
        maxLength = 25
        minLength = 7
        type      = "string"
      }
    }
    title = "UpdatePatientProfile"
    type  = "object"
  })
}

# __generated__ by Terraform from "h3e3y51de3/9ic3cw/GET/200"
resource "aws_api_gateway_method_response" "api_assignments_get_200" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "9ic3cw"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "200"
}

# __generated__ by Terraform from "h3e3y51de3/us25ig/POST/429"
resource "aws_api_gateway_method_response" "api_files_upload_url_post_429" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "us25ig"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "429"
}

# __generated__ by Terraform from "h3e3y51de3/9ic3cw/GET/500"
resource "aws_api_gateway_method_response" "api_assignments_get_500" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "9ic3cw"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "500"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/GET/401"
resource "aws_api_gateway_method_response" "api_appointments_appointment_id__get_401" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "1bmcxq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "401"
}

# __generated__ by Terraform from "h3e3y51de3/gg9rui/GET/400"
resource "aws_api_gateway_method_response" "api_files_fileid_download_url_get_400" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "gg9rui"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "400"
}

# __generated__ by Terraform from "h3e3y51de3/ga97su/GET"
resource "aws_api_gateway_method" "api_appointments_get" {
  api_key_required     = false
  authorization        = "COGNITO_USER_POOLS"
  authorization_scopes = []
  authorizer_id        = "vij8oi"
  http_method          = "GET"
  operation_name       = "get_appointments_api_appointments"
  region               = "eu-west-1"
  request_models       = {}
  request_parameters = {
    "method.request.querystring.clinician_id" = false
    "method.request.querystring.day"          = false
    "method.request.querystring.limit"        = false
    "method.request.querystring.nextToken"    = false
    "method.request.querystring.patient_id"   = false
    "method.request.querystring.status"       = false
  }
  request_validator_id = "o1jd7m"
  resource_id          = "ga97su"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/gg9rui/GET/200"
resource "aws_api_gateway_method_response" "api_files_fileid_download_url_get_200" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "gg9rui"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "200"
}

# __generated__ by Terraform from "h3e3y51de3/sxl2tx/OPTIONS/200"
resource "aws_api_gateway_integration_response" "api_erase_options_200" {
  content_handling = null
  http_method      = "OPTIONS"
  region           = "eu-west-1"
  resource_id      = "sxl2tx"
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = "'Content-Type,Authorization'"
    "method.response.header.Access-Control-Allow-Methods" = "'GET,POST,PATCH,DELETE,OPTIONS'"
    "method.response.header.Access-Control-Allow-Origin"  = "'https://outship.me'"
    "method.response.header.Cache-Control"                = "'no-store'"
    "method.response.header.Vary"                         = "'Origin'"
  }
  response_templates = {
    "application/json" = ""
  }
  rest_api_id       = "h3e3y51de3"
  selection_pattern = null
  status_code       = "200"
}

# __generated__ by Terraform from "h3e3y51de3/9ic3cw/OPTIONS"
resource "aws_api_gateway_integration" "api_assignments_options" {
  cache_key_parameters    = []
  cache_namespace         = "y3efxd"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "OPTIONS"
  integration_http_method = null
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates = {
    "application/json" = "{\"statusCode\":200}"
  }
  resource_id            = "9ic3cw"
  response_transfer_mode = "BUFFERED"
  rest_api_id            = "h3e3y51de3"
  timeout_milliseconds   = 29000
  type                   = "MOCK"
  uri                    = null
}

# __generated__ by Terraform from "h3e3y51de3/gg9rui/GET/404"
resource "aws_api_gateway_method_response" "api_files_fileid_download_url_get_404" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "gg9rui"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "404"
}

# __generated__ by Terraform from "h3e3y51de3/y117ym/PATCH/429"
resource "aws_api_gateway_method_response" "api_patients_me_patch_429" {
  http_method         = "PATCH"
  region              = "eu-west-1"
  resource_id         = "y117ym"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "429"
}

# __generated__ by Terraform from "h3e3y51de3/ep95lq/GET/400"
resource "aws_api_gateway_method_response" "api_requests_request_id__get_400" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "ep95lq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "400"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/PATCH/429"
resource "aws_api_gateway_method_response" "api_appointments_appointment_id__patch_429" {
  http_method         = "PATCH"
  region              = "eu-west-1"
  resource_id         = "1bmcxq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "429"
}

# __generated__ by Terraform from "h3e3y51de3/9ic3cw/GET/429"
resource "aws_api_gateway_method_response" "api_assignments_get_429" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "9ic3cw"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "429"
}

# __generated__ by Terraform from "h3e3y51de3/4iapm0/GET/404"
resource "aws_api_gateway_method_response" "api_patients_patient_id__get_404" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "4iapm0"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "404"
}

# __generated__ by Terraform from "h3e3y51de3/4ahapg/OPTIONS/200"
resource "aws_api_gateway_integration_response" "api_assignments_patient_id__options_200" {
  content_handling = null
  http_method      = "OPTIONS"
  region           = "eu-west-1"
  resource_id      = "4ahapg"
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = "'Content-Type,Authorization'"
    "method.response.header.Access-Control-Allow-Methods" = "'GET,POST,PATCH,DELETE,OPTIONS'"
    "method.response.header.Access-Control-Allow-Origin"  = "'https://outship.me'"
    "method.response.header.Cache-Control"                = "'no-store'"
    "method.response.header.Vary"                         = "'Origin'"
  }
  response_templates = {
    "application/json" = ""
  }
  rest_api_id       = "h3e3y51de3"
  selection_pattern = null
  status_code       = "200"
}

# __generated__ by Terraform from "h3e3y51de3/cahpn7/GET/429"
resource "aws_api_gateway_method_response" "api_clinicians_get_429" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "cahpn7"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "429"
}

# __generated__ by Terraform from "h3e3y51de3/ep95lq/GET/500"
resource "aws_api_gateway_method_response" "api_requests_request_id__get_500" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "ep95lq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "500"
}

# __generated__ by Terraform from "h3e3y51de3/hurm2t"
resource "aws_api_gateway_resource" "api_requests" {
  parent_id   = "fbnpnj"
  path_part   = "requests"
  region      = "eu-west-1"
  rest_api_id = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/y117ym/GET/403"
resource "aws_api_gateway_method_response" "api_patients_me_get_403" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "y117ym"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "403"
}

# __generated__ by Terraform from "h3e3y51de3/us25ig"
resource "aws_api_gateway_resource" "api_files_upload_url" {
  parent_id   = "ljgqvv"
  path_part   = "upload-url"
  region      = "eu-west-1"
  rest_api_id = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/cahpn7/OPTIONS/200"
resource "aws_api_gateway_method_response" "api_clinicians_options_200" {
  http_method     = "OPTIONS"
  region          = "eu-west-1"
  resource_id     = "cahpn7"
  response_models = {}
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = false
    "method.response.header.Access-Control-Allow-Methods" = false
    "method.response.header.Access-Control-Allow-Origin"  = false
    "method.response.header.Cache-Control"                = false
    "method.response.header.Vary"                         = false
  }
  rest_api_id = "h3e3y51de3"
  status_code = "200"
}

# __generated__ by Terraform from "h3e3y51de3/sxl2tx/POST/403"
resource "aws_api_gateway_method_response" "api_erase_post_403" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "sxl2tx"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "403"
}

# __generated__ by Terraform from "h3e3y51de3/9ic3cw/POST/403"
resource "aws_api_gateway_method_response" "api_assignments_post_403" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "9ic3cw"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "403"
}

# __generated__ by Terraform from "h3e3y51de3/194l4t/OPTIONS"
resource "aws_api_gateway_method" "api_export_options" {
  api_key_required     = false
  authorization        = "NONE"
  authorization_scopes = []
  authorizer_id        = null
  http_method          = "OPTIONS"
  operation_name       = null
  region               = "eu-west-1"
  request_models       = {}
  request_parameters   = {}
  request_validator_id = null
  resource_id          = "194l4t"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/gg9rui"
resource "aws_api_gateway_resource" "api_files_fileid_download_url" {
  parent_id   = "dym1b3"
  path_part   = "download-url"
  region      = "eu-west-1"
  rest_api_id = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/194l4t/GET/403"
resource "aws_api_gateway_method_response" "api_export_get_403" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "194l4t"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "403"
}

# __generated__ by Terraform from "h3e3y51de3/ga97su/GET/401"
resource "aws_api_gateway_method_response" "api_appointments_get_401" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "ga97su"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "401"
}

# __generated__ by Terraform from "h3e3y51de3/ep95lq/GET/403"
resource "aws_api_gateway_method_response" "api_requests_request_id__get_403" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "ep95lq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "403"
}

# __generated__ by Terraform from "h3e3y51de3/jooh8q"
resource "aws_api_gateway_resource" "api_visit_notes" {
  parent_id   = "fbnpnj"
  path_part   = "visit-notes"
  region      = "eu-west-1"
  rest_api_id = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/xlnafb/OPTIONS"
resource "aws_api_gateway_method" "api_audit_options" {
  api_key_required     = false
  authorization        = "NONE"
  authorization_scopes = []
  authorizer_id        = null
  http_method          = "OPTIONS"
  operation_name       = null
  region               = "eu-west-1"
  request_models       = {}
  request_parameters   = {}
  request_validator_id = null
  resource_id          = "xlnafb"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/us25ig/POST"
resource "aws_api_gateway_integration" "api_files_upload_url_post" {
  cache_key_parameters    = []
  cache_namespace         = "xvx3ig"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "POST"
  integration_http_method = "POST"
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates       = {}
  resource_id             = "us25ig"
  response_transfer_mode  = "BUFFERED"
  rest_api_id             = "h3e3y51de3"
  timeout_milliseconds    = 29000
  type                    = "AWS_PROXY"
  uri                     = "arn:aws:apigateway:eu-west-1:lambda:path/2015-03-31/functions/arn:aws:lambda:eu-west-1:199329817097:function:securecare-files/invocations"
}

# __generated__ by Terraform from "h3e3y51de3/9oc3kd/OPTIONS/200"
resource "aws_api_gateway_method_response" "api_visit_notes_patient_id_note_id__options_200" {
  http_method     = "OPTIONS"
  region          = "eu-west-1"
  resource_id     = "9oc3kd"
  response_models = {}
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = false
    "method.response.header.Access-Control-Allow-Methods" = false
    "method.response.header.Access-Control-Allow-Origin"  = false
    "method.response.header.Cache-Control"                = false
    "method.response.header.Vary"                         = false
  }
  rest_api_id = "h3e3y51de3"
  status_code = "200"
}

# __generated__ by Terraform from "h3e3y51de3/ljgqvv/GET/200"
resource "aws_api_gateway_method_response" "api_files_get_200" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "ljgqvv"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "200"
}

# __generated__ by Terraform from "h3e3y51de3/9ic3cw/POST/400"
resource "aws_api_gateway_method_response" "api_assignments_post_400" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "9ic3cw"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "400"
}

# __generated__ by Terraform from "h3e3y51de3/194l4t/OPTIONS/200"
resource "aws_api_gateway_method_response" "api_export_options_200" {
  http_method     = "OPTIONS"
  region          = "eu-west-1"
  resource_id     = "194l4t"
  response_models = {}
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = false
    "method.response.header.Access-Control-Allow-Methods" = false
    "method.response.header.Access-Control-Allow-Origin"  = false
    "method.response.header.Cache-Control"                = false
    "method.response.header.Vary"                         = false
  }
  rest_api_id = "h3e3y51de3"
  status_code = "200"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/GET/500"
resource "aws_api_gateway_method_response" "api_appointments_appointment_id__get_500" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "1bmcxq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "500"
}

# __generated__ by Terraform from "h3e3y51de3/ga97su/POST/400"
resource "aws_api_gateway_method_response" "api_appointments_post_400" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "ga97su"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "400"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/GET/403"
resource "aws_api_gateway_method_response" "api_appointments_appointment_id__get_403" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "1bmcxq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "403"
}

# __generated__ by Terraform from "h3e3y51de3/ga97su"
resource "aws_api_gateway_resource" "api_appointments" {
  parent_id   = "fbnpnj"
  path_part   = "appointments"
  region      = "eu-west-1"
  rest_api_id = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/xlnafb/GET"
resource "aws_api_gateway_integration" "api_audit_get" {
  cache_key_parameters    = []
  cache_namespace         = "7te0a8"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "GET"
  integration_http_method = "POST"
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates       = {}
  resource_id             = "xlnafb"
  response_transfer_mode  = "BUFFERED"
  rest_api_id             = "h3e3y51de3"
  timeout_milliseconds    = 29000
  type                    = "AWS_PROXY"
  uri                     = "arn:aws:apigateway:eu-west-1:lambda:path/2015-03-31/functions/arn:aws:lambda:eu-west-1:199329817097:function:securecare-audit/invocations"
}

# __generated__ by Terraform from "h3e3y51de3/xlnafb/GET/200"
resource "aws_api_gateway_method_response" "api_audit_get_200" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "xlnafb"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "200"
}

# __generated__ by Terraform from "h3e3y51de3/jooh8q/GET/400"
resource "aws_api_gateway_method_response" "api_visit_notes_get_400" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "jooh8q"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "400"
}

# __generated__ by Terraform from "h3e3y51de3/cahpn7/OPTIONS/200"
resource "aws_api_gateway_integration_response" "api_clinicians_options_200" {
  content_handling = null
  http_method      = "OPTIONS"
  region           = "eu-west-1"
  resource_id      = "cahpn7"
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = "'Content-Type,Authorization'"
    "method.response.header.Access-Control-Allow-Methods" = "'GET,POST,PATCH,DELETE,OPTIONS'"
    "method.response.header.Access-Control-Allow-Origin"  = "'https://outship.me'"
    "method.response.header.Cache-Control"                = "'no-store'"
    "method.response.header.Vary"                         = "'Origin'"
  }
  response_templates = {
    "application/json" = ""
  }
  rest_api_id       = "h3e3y51de3"
  selection_pattern = null
  status_code       = "200"
}

# __generated__ by Terraform from "h3e3y51de3/EraseRequest"
resource "aws_api_gateway_model" "eraserequest" {
  content_type = "application/json"
  description  = null
  name         = "EraseRequest"
  region       = "eu-west-1"
  rest_api_id  = "h3e3y51de3"
  schema = jsonencode({
    properties = {
      confirm = {
        type = "boolean"
      }
      reason = {
        maxLength = 500
        minLength = 5
        type      = "string"
      }
    }
    required = ["confirm", "reason"]
    title    = "EraseRequest"
    type     = "object"
  })
}

# __generated__ by Terraform from "h3e3y51de3/y117ym/GET"
resource "aws_api_gateway_integration" "api_patients_me_get" {
  cache_key_parameters    = []
  cache_namespace         = "hyr1jo"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "GET"
  integration_http_method = "POST"
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates       = {}
  resource_id             = "y117ym"
  response_transfer_mode  = "BUFFERED"
  rest_api_id             = "h3e3y51de3"
  timeout_milliseconds    = 29000
  type                    = "AWS_PROXY"
  uri                     = "arn:aws:apigateway:eu-west-1:lambda:path/2015-03-31/functions/arn:aws:lambda:eu-west-1:199329817097:function:securecare-patients/invocations"
}

# __generated__ by Terraform from "h3e3y51de3/ga97su/POST/403"
resource "aws_api_gateway_method_response" "api_appointments_post_403" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "ga97su"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "403"
}

# __generated__ by Terraform from "h3e3y51de3/9ic3cw/OPTIONS/200"
resource "aws_api_gateway_integration_response" "api_assignments_options_200" {
  content_handling = null
  http_method      = "OPTIONS"
  region           = "eu-west-1"
  resource_id      = "9ic3cw"
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = "'Content-Type,Authorization'"
    "method.response.header.Access-Control-Allow-Methods" = "'GET,POST,PATCH,DELETE,OPTIONS'"
    "method.response.header.Access-Control-Allow-Origin"  = "'https://outship.me'"
    "method.response.header.Cache-Control"                = "'no-store'"
    "method.response.header.Vary"                         = "'Origin'"
  }
  response_templates = {
    "application/json" = ""
  }
  rest_api_id       = "h3e3y51de3"
  selection_pattern = null
  status_code       = "200"
}

# __generated__ by Terraform from "h3e3y51de3/194l4t/GET/400"
resource "aws_api_gateway_method_response" "api_export_get_400" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "194l4t"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "400"
}

# __generated__ by Terraform from "h3e3y51de3/ga97su/GET/500"
resource "aws_api_gateway_method_response" "api_appointments_get_500" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "ga97su"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "500"
}

# __generated__ by Terraform from "h3e3y51de3/4ahapg/OPTIONS/200"
resource "aws_api_gateway_method_response" "api_assignments_patient_id__options_200" {
  http_method     = "OPTIONS"
  region          = "eu-west-1"
  resource_id     = "4ahapg"
  response_models = {}
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = false
    "method.response.header.Access-Control-Allow-Methods" = false
    "method.response.header.Access-Control-Allow-Origin"  = false
    "method.response.header.Cache-Control"                = false
    "method.response.header.Vary"                         = false
  }
  rest_api_id = "h3e3y51de3"
  status_code = "200"
}

# __generated__ by Terraform from "h3e3y51de3/4ahapg/DELETE/401"
resource "aws_api_gateway_method_response" "api_assignments_patient_id__delete_401" {
  http_method         = "DELETE"
  region              = "eu-west-1"
  resource_id         = "4ahapg"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "401"
}

# __generated__ by Terraform from "h3e3y51de3/cahpn7/GET"
resource "aws_api_gateway_integration" "api_clinicians_get" {
  cache_key_parameters    = []
  cache_namespace         = "y1uljn"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "GET"
  integration_http_method = "POST"
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates       = {}
  resource_id             = "cahpn7"
  response_transfer_mode  = "BUFFERED"
  rest_api_id             = "h3e3y51de3"
  timeout_milliseconds    = 29000
  type                    = "AWS_PROXY"
  uri                     = "arn:aws:apigateway:eu-west-1:lambda:path/2015-03-31/functions/arn:aws:lambda:eu-west-1:199329817097:function:securecare-appointments/invocations"
}

# __generated__ by Terraform from "h3e3y51de3/o1jd7m"
resource "aws_api_gateway_request_validator" "validate_body_and_params" {
  name                        = "validate-body-and-params"
  region                      = "eu-west-1"
  rest_api_id                 = "h3e3y51de3"
  validate_request_body       = true
  validate_request_parameters = true
}

# __generated__ by Terraform from "h3e3y51de3/9oc3kd/GET"
resource "aws_api_gateway_method" "api_visit_notes_patient_id_note_id__get" {
  api_key_required     = false
  authorization        = "COGNITO_USER_POOLS"
  authorization_scopes = []
  authorizer_id        = "vij8oi"
  http_method          = "GET"
  operation_name       = "get_visit-notes_api_visit-notes_patient_id_note_id"
  region               = "eu-west-1"
  request_models       = {}
  request_parameters = {
    "method.request.path.note_id"    = true
    "method.request.path.patient_id" = true
  }
  request_validator_id = "o1jd7m"
  resource_id          = "9oc3kd"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/jooh8q/GET"
resource "aws_api_gateway_method" "api_visit_notes_get" {
  api_key_required     = false
  authorization        = "COGNITO_USER_POOLS"
  authorization_scopes = []
  authorizer_id        = "vij8oi"
  http_method          = "GET"
  operation_name       = "get_visit-notes_api_visit-notes"
  region               = "eu-west-1"
  request_models       = {}
  request_parameters = {
    "method.request.querystring.limit"      = false
    "method.request.querystring.nextToken"  = false
    "method.request.querystring.patient_id" = false
  }
  request_validator_id = "o1jd7m"
  resource_id          = "jooh8q"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/ep95lq/GET"
resource "aws_api_gateway_integration" "api_requests_request_id__get" {
  cache_key_parameters    = []
  cache_namespace         = "65k7gw"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "GET"
  integration_http_method = "POST"
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates       = {}
  resource_id             = "ep95lq"
  response_transfer_mode  = "BUFFERED"
  rest_api_id             = "h3e3y51de3"
  timeout_milliseconds    = 29000
  type                    = "AWS_PROXY"
  uri                     = "arn:aws:apigateway:eu-west-1:lambda:path/2015-03-31/functions/arn:aws:lambda:eu-west-1:199329817097:function:securecare-export/invocations"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/PATCH/409"
resource "aws_api_gateway_method_response" "api_appointments_appointment_id__patch_409" {
  http_method         = "PATCH"
  region              = "eu-west-1"
  resource_id         = "1bmcxq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "409"
}

# __generated__ by Terraform from "h3e3y51de3/9ic3cw/POST/429"
resource "aws_api_gateway_method_response" "api_assignments_post_429" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "9ic3cw"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "429"
}

# __generated__ by Terraform from "h3e3y51de3/82ns75"
resource "aws_api_gateway_deployment" "dev" {
  description = null
  region      = "eu-west-1"
  rest_api_id = "h3e3y51de3"
  triggers    = null
  variables   = null
}

# __generated__ by Terraform from "h3e3y51de3/ga97su/POST/500"
resource "aws_api_gateway_method_response" "api_appointments_post_500" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "ga97su"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "500"
}

# __generated__ by Terraform from "h3e3y51de3/194l4t/OPTIONS/200"
resource "aws_api_gateway_integration_response" "api_export_options_200" {
  content_handling = null
  http_method      = "OPTIONS"
  region           = "eu-west-1"
  resource_id      = "194l4t"
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = "'Content-Type,Authorization'"
    "method.response.header.Access-Control-Allow-Methods" = "'GET,POST,PATCH,DELETE,OPTIONS'"
    "method.response.header.Access-Control-Allow-Origin"  = "'https://outship.me'"
    "method.response.header.Cache-Control"                = "'no-store'"
    "method.response.header.Vary"                         = "'Origin'"
  }
  response_templates = {
    "application/json" = ""
  }
  rest_api_id       = "h3e3y51de3"
  selection_pattern = null
  status_code       = "200"
}

# __generated__ by Terraform from "h3e3y51de3/c9hd0q/POST/404"
resource "aws_api_gateway_method_response" "api_visit_notes_patient_id__post_404" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "c9hd0q"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "404"
}

# __generated__ by Terraform from "h3e3y51de3/9oc3kd/GET/401"
resource "aws_api_gateway_method_response" "api_visit_notes_patient_id_note_id__get_401" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "9oc3kd"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "401"
}

# __generated__ by Terraform from "h3e3y51de3/9oc3kd/GET/404"
resource "aws_api_gateway_method_response" "api_visit_notes_patient_id_note_id__get_404" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "9oc3kd"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "404"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/GET/404"
resource "aws_api_gateway_method_response" "api_appointments_appointment_id__get_404" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "1bmcxq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "404"
}

# __generated__ by Terraform from "h3e3y51de3/ljgqvv/GET"
resource "aws_api_gateway_method" "api_files_get" {
  api_key_required     = false
  authorization        = "COGNITO_USER_POOLS"
  authorization_scopes = []
  authorizer_id        = "vij8oi"
  http_method          = "GET"
  operation_name       = "get_files_api_files"
  region               = "eu-west-1"
  request_models       = {}
  request_parameters = {
    "method.request.querystring.limit"      = false
    "method.request.querystring.nextToken"  = false
    "method.request.querystring.patient_id" = false
  }
  request_validator_id = "o1jd7m"
  resource_id          = "ljgqvv"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/9ic3cw/POST"
resource "aws_api_gateway_integration" "api_assignments_post" {
  cache_key_parameters    = []
  cache_namespace         = "y3efxd"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "POST"
  integration_http_method = "POST"
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates       = {}
  resource_id             = "9ic3cw"
  response_transfer_mode  = "BUFFERED"
  rest_api_id             = "h3e3y51de3"
  timeout_milliseconds    = 29000
  type                    = "AWS_PROXY"
  uri                     = "arn:aws:apigateway:eu-west-1:lambda:path/2015-03-31/functions/arn:aws:lambda:eu-west-1:199329817097:function:securecare-assignments/invocations"
}

# __generated__ by Terraform from "h3e3y51de3/4ahapg"
resource "aws_api_gateway_resource" "api_assignments_patient_id" {
  parent_id   = "9ic3cw"
  path_part   = "{patient_id}"
  region      = "eu-west-1"
  rest_api_id = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/4ahapg/DELETE/403"
resource "aws_api_gateway_method_response" "api_assignments_patient_id__delete_403" {
  http_method         = "DELETE"
  region              = "eu-west-1"
  resource_id         = "4ahapg"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "403"
}

# __generated__ by Terraform from "h3e3y51de3/9oc3kd/OPTIONS/200"
resource "aws_api_gateway_integration_response" "api_visit_notes_patient_id_note_id__options_200" {
  content_handling = null
  http_method      = "OPTIONS"
  region           = "eu-west-1"
  resource_id      = "9oc3kd"
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = "'Content-Type,Authorization'"
    "method.response.header.Access-Control-Allow-Methods" = "'GET,POST,PATCH,DELETE,OPTIONS'"
    "method.response.header.Access-Control-Allow-Origin"  = "'https://outship.me'"
    "method.response.header.Cache-Control"                = "'no-store'"
    "method.response.header.Vary"                         = "'Origin'"
  }
  response_templates = {
    "application/json" = ""
  }
  rest_api_id       = "h3e3y51de3"
  selection_pattern = null
  status_code       = "200"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/OPTIONS/200"
resource "aws_api_gateway_integration_response" "api_appointments_appointment_id__options_200" {
  content_handling = null
  http_method      = "OPTIONS"
  region           = "eu-west-1"
  resource_id      = "1bmcxq"
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = "'Content-Type,Authorization'"
    "method.response.header.Access-Control-Allow-Methods" = "'GET,POST,PATCH,DELETE,OPTIONS'"
    "method.response.header.Access-Control-Allow-Origin"  = "'https://outship.me'"
    "method.response.header.Cache-Control"                = "'no-store'"
    "method.response.header.Vary"                         = "'Origin'"
  }
  response_templates = {
    "application/json" = ""
  }
  rest_api_id       = "h3e3y51de3"
  selection_pattern = null
  status_code       = "200"
}

# __generated__ by Terraform from "h3e3y51de3/jooh8q/OPTIONS"
resource "aws_api_gateway_integration" "api_visit_notes_options" {
  cache_key_parameters    = []
  cache_namespace         = "rf7vmp"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "OPTIONS"
  integration_http_method = null
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates = {
    "application/json" = "{\"statusCode\":200}"
  }
  resource_id            = "jooh8q"
  response_transfer_mode = "BUFFERED"
  rest_api_id            = "h3e3y51de3"
  timeout_milliseconds   = 29000
  type                   = "MOCK"
  uri                    = null
}

# __generated__ by Terraform from "h3e3y51de3/ep95lq/GET/404"
resource "aws_api_gateway_method_response" "api_requests_request_id__get_404" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "ep95lq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "404"
}

# __generated__ by Terraform from "h3e3y51de3/gg9rui/GET/500"
resource "aws_api_gateway_method_response" "api_files_fileid_download_url_get_500" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "gg9rui"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "500"
}

# __generated__ by Terraform from "h3e3y51de3/4iapm0/OPTIONS"
resource "aws_api_gateway_integration" "api_patients_patient_id__options" {
  cache_key_parameters    = []
  cache_namespace         = "f6zvd9"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "OPTIONS"
  integration_http_method = null
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates = {
    "application/json" = "{\"statusCode\":200}"
  }
  resource_id            = "4iapm0"
  response_transfer_mode = "BUFFERED"
  rest_api_id            = "h3e3y51de3"
  timeout_milliseconds   = 29000
  type                   = "MOCK"
  uri                    = null
}

# __generated__ by Terraform from "h3e3y51de3/gg9rui/OPTIONS"
resource "aws_api_gateway_method" "api_files_fileid_download_url_options" {
  api_key_required     = false
  authorization        = "NONE"
  authorization_scopes = []
  authorizer_id        = null
  http_method          = "OPTIONS"
  operation_name       = null
  region               = "eu-west-1"
  request_models       = {}
  request_parameters = {
    "method.request.path.fileId" = true
  }
  request_validator_id = null
  resource_id          = "gg9rui"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/9oc3kd/GET/500"
resource "aws_api_gateway_method_response" "api_visit_notes_patient_id_note_id__get_500" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "9oc3kd"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "500"
}

# __generated__ by Terraform from "h3e3y51de3/xlnafb/GET/500"
resource "aws_api_gateway_method_response" "api_audit_get_500" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "xlnafb"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "500"
}

# __generated__ by Terraform from "h3e3y51de3/cahpn7/GET/400"
resource "aws_api_gateway_method_response" "api_clinicians_get_400" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "cahpn7"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "400"
}

# __generated__ by Terraform from "h3e3y51de3/c9hd0q/OPTIONS/200"
resource "aws_api_gateway_integration_response" "api_visit_notes_patient_id__options_200" {
  content_handling = null
  http_method      = "OPTIONS"
  region           = "eu-west-1"
  resource_id      = "c9hd0q"
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = "'Content-Type,Authorization'"
    "method.response.header.Access-Control-Allow-Methods" = "'GET,POST,PATCH,DELETE,OPTIONS'"
    "method.response.header.Access-Control-Allow-Origin"  = "'https://outship.me'"
    "method.response.header.Cache-Control"                = "'no-store'"
    "method.response.header.Vary"                         = "'Origin'"
  }
  response_templates = {
    "application/json" = ""
  }
  rest_api_id       = "h3e3y51de3"
  selection_pattern = null
  status_code       = "200"
}

# __generated__ by Terraform from "h3e3y51de3/xlnafb/OPTIONS/200"
resource "aws_api_gateway_integration_response" "api_audit_options_200" {
  content_handling = null
  http_method      = "OPTIONS"
  region           = "eu-west-1"
  resource_id      = "xlnafb"
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = "'Content-Type,Authorization'"
    "method.response.header.Access-Control-Allow-Methods" = "'GET,POST,PATCH,DELETE,OPTIONS'"
    "method.response.header.Access-Control-Allow-Origin"  = "'https://outship.me'"
    "method.response.header.Cache-Control"                = "'no-store'"
    "method.response.header.Vary"                         = "'Origin'"
  }
  response_templates = {
    "application/json" = ""
  }
  rest_api_id       = "h3e3y51de3"
  selection_pattern = null
  status_code       = "200"
}

# __generated__ by Terraform from "h3e3y51de3/ga97su/POST/201"
resource "aws_api_gateway_method_response" "api_appointments_post_201" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "ga97su"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "201"
}

# __generated__ by Terraform from "h3e3y51de3/cahpn7/GET/403"
resource "aws_api_gateway_method_response" "api_clinicians_get_403" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "cahpn7"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "403"
}

# __generated__ by Terraform from "h3e3y51de3/dym1b3"
resource "aws_api_gateway_resource" "api_files_fileid" {
  parent_id   = "ljgqvv"
  path_part   = "{fileId}"
  region      = "eu-west-1"
  rest_api_id = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/DELETE/500"
resource "aws_api_gateway_method_response" "api_appointments_appointment_id__delete_500" {
  http_method         = "DELETE"
  region              = "eu-west-1"
  resource_id         = "1bmcxq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "500"
}

# __generated__ by Terraform from "h3e3y51de3/CreateAppointment"
resource "aws_api_gateway_model" "createappointment" {
  content_type = "application/json"
  description  = null
  name         = "CreateAppointment"
  region       = "eu-west-1"
  rest_api_id  = "h3e3y51de3"
  schema = jsonencode({
    properties = {
      clinician_id = {
        maxLength = 128
        minLength = 1
        type      = "string"
      }
      patient_id = {
        maxLength = 128
        minLength = 1
        type      = "string"
      }
      startsAt = {
        maxLength = 35
        minLength = 20
        type      = "string"
      }
      visitType = {
        enum = ["consultation", "follow_up", "lab_visit"]
        type = "string"
      }
    }
    required = ["clinician_id", "startsAt", "visitType"]
    title    = "CreateAppointment"
    type     = "object"
  })
}

# __generated__ by Terraform from "h3e3y51de3/jooh8q/GET/403"
resource "aws_api_gateway_method_response" "api_visit_notes_get_403" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "jooh8q"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "403"
}

# __generated__ by Terraform from "h3e3y51de3/ga97su/POST/409"
resource "aws_api_gateway_method_response" "api_appointments_post_409" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "ga97su"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "409"
}

# __generated__ by Terraform from "h3e3y51de3/ljgqvv/GET/400"
resource "aws_api_gateway_method_response" "api_files_get_400" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "ljgqvv"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "400"
}

# __generated__ by Terraform from "h3e3y51de3/us25ig/OPTIONS/200"
resource "aws_api_gateway_integration_response" "api_files_upload_url_options_200" {
  content_handling = null
  http_method      = "OPTIONS"
  region           = "eu-west-1"
  resource_id      = "us25ig"
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = "'Content-Type,Authorization'"
    "method.response.header.Access-Control-Allow-Methods" = "'GET,POST,PATCH,DELETE,OPTIONS'"
    "method.response.header.Access-Control-Allow-Origin"  = "'https://outship.me'"
    "method.response.header.Cache-Control"                = "'no-store'"
    "method.response.header.Vary"                         = "'Origin'"
  }
  response_templates = {
    "application/json" = ""
  }
  rest_api_id       = "h3e3y51de3"
  selection_pattern = null
  status_code       = "200"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/OPTIONS"
resource "aws_api_gateway_method" "api_appointments_appointment_id__options" {
  api_key_required     = false
  authorization        = "NONE"
  authorization_scopes = []
  authorizer_id        = null
  http_method          = "OPTIONS"
  operation_name       = null
  region               = "eu-west-1"
  request_models       = {}
  request_parameters = {
    "method.request.path.appointment_id" = true
  }
  request_validator_id = null
  resource_id          = "1bmcxq"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/sxl2tx/OPTIONS"
resource "aws_api_gateway_integration" "api_erase_options" {
  cache_key_parameters    = []
  cache_namespace         = "qeo8z0"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "OPTIONS"
  integration_http_method = null
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates = {
    "application/json" = "{\"statusCode\":200}"
  }
  resource_id            = "sxl2tx"
  response_transfer_mode = "BUFFERED"
  rest_api_id            = "h3e3y51de3"
  timeout_milliseconds   = 29000
  type                   = "MOCK"
  uri                    = null
}

# __generated__ by Terraform from "h3e3y51de3/194l4t/GET"
resource "aws_api_gateway_integration" "api_export_get" {
  cache_key_parameters    = []
  cache_namespace         = "ckdo4b"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "GET"
  integration_http_method = "POST"
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates       = {}
  resource_id             = "194l4t"
  response_transfer_mode  = "BUFFERED"
  rest_api_id             = "h3e3y51de3"
  timeout_milliseconds    = 29000
  type                    = "AWS_PROXY"
  uri                     = "arn:aws:apigateway:eu-west-1:lambda:path/2015-03-31/functions/arn:aws:lambda:eu-west-1:199329817097:function:securecare-export/invocations"
}

# __generated__ by Terraform from "h3e3y51de3/4iapm0/GET/400"
resource "aws_api_gateway_method_response" "api_patients_patient_id__get_400" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "4iapm0"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "400"
}

# __generated__ by Terraform from "h3e3y51de3/sxl2tx/POST/200"
resource "aws_api_gateway_method_response" "api_erase_post_200" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "sxl2tx"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "200"
}

# __generated__ by Terraform from "h3e3y51de3/4iapm0/OPTIONS/200"
resource "aws_api_gateway_method_response" "api_patients_patient_id__options_200" {
  http_method     = "OPTIONS"
  region          = "eu-west-1"
  resource_id     = "4iapm0"
  response_models = {}
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = false
    "method.response.header.Access-Control-Allow-Methods" = false
    "method.response.header.Access-Control-Allow-Origin"  = false
    "method.response.header.Cache-Control"                = false
    "method.response.header.Vary"                         = false
  }
  rest_api_id = "h3e3y51de3"
  status_code = "200"
}

# __generated__ by Terraform from "h3e3y51de3/y117ym/OPTIONS/200"
resource "aws_api_gateway_integration_response" "api_patients_me_options_200" {
  content_handling = null
  http_method      = "OPTIONS"
  region           = "eu-west-1"
  resource_id      = "y117ym"
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = "'Content-Type,Authorization'"
    "method.response.header.Access-Control-Allow-Methods" = "'GET,POST,PATCH,DELETE,OPTIONS'"
    "method.response.header.Access-Control-Allow-Origin"  = "'https://outship.me'"
    "method.response.header.Cache-Control"                = "'no-store'"
    "method.response.header.Vary"                         = "'Origin'"
  }
  response_templates = {
    "application/json" = ""
  }
  rest_api_id       = "h3e3y51de3"
  selection_pattern = null
  status_code       = "200"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/PATCH/403"
resource "aws_api_gateway_method_response" "api_appointments_appointment_id__patch_403" {
  http_method         = "PATCH"
  region              = "eu-west-1"
  resource_id         = "1bmcxq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "403"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/PATCH/404"
resource "aws_api_gateway_method_response" "api_appointments_appointment_id__patch_404" {
  http_method         = "PATCH"
  region              = "eu-west-1"
  resource_id         = "1bmcxq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "404"
}

# __generated__ by Terraform from "h3e3y51de3/c9hd0q/POST"
resource "aws_api_gateway_method" "api_visit_notes_patient_id__post" {
  api_key_required     = false
  authorization        = "COGNITO_USER_POOLS"
  authorization_scopes = []
  authorizer_id        = "vij8oi"
  http_method          = "POST"
  operation_name       = "post_visit-notes_api_visit-notes_patient_id"
  region               = "eu-west-1"
  request_models = {
    "application/json" = "CreateVisitNote"
  }
  request_parameters = {
    "method.request.path.patient_id" = true
  }
  request_validator_id = "o1jd7m"
  resource_id          = "c9hd0q"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/ep95lq/GET/429"
resource "aws_api_gateway_method_response" "api_requests_request_id__get_429" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "ep95lq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "429"
}

# __generated__ by Terraform from "h3e3y51de3/sxl2tx/OPTIONS/200"
resource "aws_api_gateway_method_response" "api_erase_options_200" {
  http_method     = "OPTIONS"
  region          = "eu-west-1"
  resource_id     = "sxl2tx"
  response_models = {}
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = false
    "method.response.header.Access-Control-Allow-Methods" = false
    "method.response.header.Access-Control-Allow-Origin"  = false
    "method.response.header.Cache-Control"                = false
    "method.response.header.Vary"                         = false
  }
  rest_api_id = "h3e3y51de3"
  status_code = "200"
}

# __generated__ by Terraform from "h3e3y51de3/xlnafb/GET/429"
resource "aws_api_gateway_method_response" "api_audit_get_429" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "xlnafb"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "429"
}

# __generated__ by Terraform from "h3e3y51de3/y117ym/PATCH/401"
resource "aws_api_gateway_method_response" "api_patients_me_patch_401" {
  http_method         = "PATCH"
  region              = "eu-west-1"
  resource_id         = "y117ym"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "401"
}

# __generated__ by Terraform from "h3e3y51de3/4ahapg/DELETE/500"
resource "aws_api_gateway_method_response" "api_assignments_patient_id__delete_500" {
  http_method         = "DELETE"
  region              = "eu-west-1"
  resource_id         = "4ahapg"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "500"
}

# __generated__ by Terraform from "h3e3y51de3/4ahapg/DELETE/404"
resource "aws_api_gateway_method_response" "api_assignments_patient_id__delete_404" {
  http_method         = "DELETE"
  region              = "eu-west-1"
  resource_id         = "4ahapg"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "404"
}

# __generated__ by Terraform from "h3e3y51de3/ga97su/POST/429"
resource "aws_api_gateway_method_response" "api_appointments_post_429" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "ga97su"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "429"
}

# __generated__ by Terraform from "h3e3y51de3/194l4t/OPTIONS"
resource "aws_api_gateway_integration" "api_export_options" {
  cache_key_parameters    = []
  cache_namespace         = "ckdo4b"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "OPTIONS"
  integration_http_method = null
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates = {
    "application/json" = "{\"statusCode\":200}"
  }
  resource_id            = "194l4t"
  response_transfer_mode = "BUFFERED"
  rest_api_id            = "h3e3y51de3"
  timeout_milliseconds   = 29000
  type                   = "MOCK"
  uri                    = null
}

# __generated__ by Terraform from "h3e3y51de3/cahpn7/GET/401"
resource "aws_api_gateway_method_response" "api_clinicians_get_401" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "cahpn7"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "401"
}

# __generated__ by Terraform from "h3e3y51de3/ga97su/POST"
resource "aws_api_gateway_integration" "api_appointments_post" {
  cache_key_parameters    = []
  cache_namespace         = "cna4zt"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "POST"
  integration_http_method = "POST"
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates       = {}
  resource_id             = "ga97su"
  response_transfer_mode  = "BUFFERED"
  rest_api_id             = "h3e3y51de3"
  timeout_milliseconds    = 29000
  type                    = "AWS_PROXY"
  uri                     = "arn:aws:apigateway:eu-west-1:lambda:path/2015-03-31/functions/arn:aws:lambda:eu-west-1:199329817097:function:securecare-appointments/invocations"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/GET"
resource "aws_api_gateway_method" "api_appointments_appointment_id__get" {
  api_key_required     = false
  authorization        = "COGNITO_USER_POOLS"
  authorization_scopes = []
  authorizer_id        = "vij8oi"
  http_method          = "GET"
  operation_name       = "get_appointments_api_appointments_appointment_id"
  region               = "eu-west-1"
  request_models       = {}
  request_parameters = {
    "method.request.path.appointment_id" = true
  }
  request_validator_id = "o1jd7m"
  resource_id          = "1bmcxq"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/4iapm0/GET/200"
resource "aws_api_gateway_method_response" "api_patients_patient_id__get_200" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "4iapm0"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "200"
}

# __generated__ by Terraform from "h3e3y51de3/c9hd0q/OPTIONS"
resource "aws_api_gateway_method" "api_visit_notes_patient_id__options" {
  api_key_required     = false
  authorization        = "NONE"
  authorization_scopes = []
  authorizer_id        = null
  http_method          = "OPTIONS"
  operation_name       = null
  region               = "eu-west-1"
  request_models       = {}
  request_parameters = {
    "method.request.path.patient_id" = true
  }
  request_validator_id = null
  resource_id          = "c9hd0q"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/9oc3kd/GET/429"
resource "aws_api_gateway_method_response" "api_visit_notes_patient_id_note_id__get_429" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "9oc3kd"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "429"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/OPTIONS"
resource "aws_api_gateway_integration" "api_appointments_appointment_id__options" {
  cache_key_parameters    = []
  cache_namespace         = "32sre6"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "OPTIONS"
  integration_http_method = null
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates = {
    "application/json" = "{\"statusCode\":200}"
  }
  resource_id            = "1bmcxq"
  response_transfer_mode = "BUFFERED"
  rest_api_id            = "h3e3y51de3"
  timeout_milliseconds   = 29000
  type                   = "MOCK"
  uri                    = null
}

# __generated__ by Terraform from "h3e3y51de3/ljgqvv/GET/500"
resource "aws_api_gateway_method_response" "api_files_get_500" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "ljgqvv"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "500"
}

# __generated__ by Terraform from "h3e3y51de3/4ahapg/DELETE/429"
resource "aws_api_gateway_method_response" "api_assignments_patient_id__delete_429" {
  http_method         = "DELETE"
  region              = "eu-west-1"
  resource_id         = "4ahapg"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "429"
}

# __generated__ by Terraform from "h3e3y51de3/4iapm0/GET/500"
resource "aws_api_gateway_method_response" "api_patients_patient_id__get_500" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "4iapm0"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "500"
}

# __generated__ by Terraform from "h3e3y51de3/y117ym/GET/400"
resource "aws_api_gateway_method_response" "api_patients_me_get_400" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "y117ym"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "400"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/DELETE"
resource "aws_api_gateway_method" "api_appointments_appointment_id__delete" {
  api_key_required     = false
  authorization        = "COGNITO_USER_POOLS"
  authorization_scopes = []
  authorizer_id        = "vij8oi"
  http_method          = "DELETE"
  operation_name       = "delete_appointments_api_appointments_appointment_id"
  region               = "eu-west-1"
  request_models       = {}
  request_parameters = {
    "method.request.path.appointment_id" = true
  }
  request_validator_id = "o1jd7m"
  resource_id          = "1bmcxq"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/194l4t/GET/500"
resource "aws_api_gateway_method_response" "api_export_get_500" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "194l4t"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "500"
}

# __generated__ by Terraform from "h3e3y51de3/4iapm0/GET"
resource "aws_api_gateway_integration" "api_patients_patient_id__get" {
  cache_key_parameters    = []
  cache_namespace         = "f6zvd9"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "GET"
  integration_http_method = "POST"
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates       = {}
  resource_id             = "4iapm0"
  response_transfer_mode  = "BUFFERED"
  rest_api_id             = "h3e3y51de3"
  timeout_milliseconds    = 29000
  type                    = "AWS_PROXY"
  uri                     = "arn:aws:apigateway:eu-west-1:lambda:path/2015-03-31/functions/arn:aws:lambda:eu-west-1:199329817097:function:securecare-patients/invocations"
}

# __generated__ by Terraform from "h3e3y51de3/y117ym/OPTIONS"
resource "aws_api_gateway_integration" "api_patients_me_options" {
  cache_key_parameters    = []
  cache_namespace         = "hyr1jo"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "OPTIONS"
  integration_http_method = null
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates = {
    "application/json" = "{\"statusCode\":200}"
  }
  resource_id            = "y117ym"
  response_transfer_mode = "BUFFERED"
  rest_api_id            = "h3e3y51de3"
  timeout_milliseconds   = 29000
  type                   = "MOCK"
  uri                    = null
}

# __generated__ by Terraform from "h3e3y51de3/sxl2tx"
resource "aws_api_gateway_resource" "api_erase" {
  parent_id   = "fbnpnj"
  path_part   = "erase"
  region      = "eu-west-1"
  rest_api_id = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/9ic3cw/POST"
resource "aws_api_gateway_method" "api_assignments_post" {
  api_key_required     = false
  authorization        = "COGNITO_USER_POOLS"
  authorization_scopes = []
  authorizer_id        = "vij8oi"
  http_method          = "POST"
  operation_name       = "post_assignments_api_assignments"
  region               = "eu-west-1"
  request_models = {
    "application/json" = "CreateAssignment"
  }
  request_parameters   = {}
  request_validator_id = "o1jd7m"
  resource_id          = "9ic3cw"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/DELETE"
resource "aws_api_gateway_integration" "api_appointments_appointment_id__delete" {
  cache_key_parameters    = []
  cache_namespace         = "32sre6"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "DELETE"
  integration_http_method = "POST"
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates       = {}
  resource_id             = "1bmcxq"
  response_transfer_mode  = "BUFFERED"
  rest_api_id             = "h3e3y51de3"
  timeout_milliseconds    = 29000
  type                    = "AWS_PROXY"
  uri                     = "arn:aws:apigateway:eu-west-1:lambda:path/2015-03-31/functions/arn:aws:lambda:eu-west-1:199329817097:function:securecare-appointments/invocations"
}

# __generated__ by Terraform from "h3e3y51de3/9oc3kd/GET/400"
resource "aws_api_gateway_method_response" "api_visit_notes_patient_id_note_id__get_400" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "9oc3kd"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "400"
}

# __generated__ by Terraform from "h3e3y51de3/cahpn7/GET/500"
resource "aws_api_gateway_method_response" "api_clinicians_get_500" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "cahpn7"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "500"
}

# __generated__ by Terraform from "h3e3y51de3/CreateAssignment"
resource "aws_api_gateway_model" "createassignment" {
  content_type = "application/json"
  description  = null
  name         = "CreateAssignment"
  region       = "eu-west-1"
  rest_api_id  = "h3e3y51de3"
  schema = jsonencode({
    properties = {
      clinician_id = {
        maxLength = 128
        minLength = 1
        type      = "string"
      }
      patient_id = {
        maxLength = 128
        minLength = 1
        type      = "string"
      }
    }
    required = ["clinician_id", "patient_id"]
    title    = "CreateAssignment"
    type     = "object"
  })
}

# __generated__ by Terraform from "h3e3y51de3/9ic3cw/GET/401"
resource "aws_api_gateway_method_response" "api_assignments_get_401" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "9ic3cw"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "401"
}

# __generated__ by Terraform from "h3e3y51de3/xlnafb/GET/401"
resource "aws_api_gateway_method_response" "api_audit_get_401" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "xlnafb"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "401"
}

# __generated__ by Terraform from "h3e3y51de3/4ahapg/OPTIONS"
resource "aws_api_gateway_integration" "api_assignments_patient_id__options" {
  cache_key_parameters    = []
  cache_namespace         = "smxv5n"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "OPTIONS"
  integration_http_method = null
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates = {
    "application/json" = "{\"statusCode\":200}"
  }
  resource_id            = "4ahapg"
  response_transfer_mode = "BUFFERED"
  rest_api_id            = "h3e3y51de3"
  timeout_milliseconds   = 29000
  type                   = "MOCK"
  uri                    = null
}

# __generated__ by Terraform from "h3e3y51de3/us25ig/POST/500"
resource "aws_api_gateway_method_response" "api_files_upload_url_post_500" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "us25ig"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "500"
}

# __generated__ by Terraform from "h3e3y51de3/y117ym"
resource "aws_api_gateway_resource" "api_patients_me" {
  parent_id   = "kagd7e"
  path_part   = "me"
  region      = "eu-west-1"
  rest_api_id = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/xlnafb/GET/400"
resource "aws_api_gateway_method_response" "api_audit_get_400" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "xlnafb"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "400"
}

# __generated__ by Terraform from "h3e3y51de3/cahpn7"
resource "aws_api_gateway_resource" "api_clinicians" {
  parent_id   = "fbnpnj"
  path_part   = "clinicians"
  region      = "eu-west-1"
  rest_api_id = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/cahpn7/GET/200"
resource "aws_api_gateway_method_response" "api_clinicians_get_200" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "cahpn7"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "200"
}

# __generated__ by Terraform from "h3e3y51de3/y117ym/PATCH/200"
resource "aws_api_gateway_method_response" "api_patients_me_patch_200" {
  http_method         = "PATCH"
  region              = "eu-west-1"
  resource_id         = "y117ym"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "200"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/PATCH/500"
resource "aws_api_gateway_method_response" "api_appointments_appointment_id__patch_500" {
  http_method         = "PATCH"
  region              = "eu-west-1"
  resource_id         = "1bmcxq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "500"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/GET"
resource "aws_api_gateway_integration" "api_appointments_appointment_id__get" {
  cache_key_parameters    = []
  cache_namespace         = "32sre6"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "GET"
  integration_http_method = "POST"
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates       = {}
  resource_id             = "1bmcxq"
  response_transfer_mode  = "BUFFERED"
  rest_api_id             = "h3e3y51de3"
  timeout_milliseconds    = 29000
  type                    = "AWS_PROXY"
  uri                     = "arn:aws:apigateway:eu-west-1:lambda:path/2015-03-31/functions/arn:aws:lambda:eu-west-1:199329817097:function:securecare-appointments/invocations"
}

# __generated__ by Terraform from "h3e3y51de3/c9hd0q/POST/429"
resource "aws_api_gateway_method_response" "api_visit_notes_patient_id__post_429" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "c9hd0q"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "429"
}

# __generated__ by Terraform from "h3e3y51de3/ljgqvv"
resource "aws_api_gateway_resource" "api_files" {
  parent_id   = "fbnpnj"
  path_part   = "files"
  region      = "eu-west-1"
  rest_api_id = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/sxl2tx/POST/401"
resource "aws_api_gateway_method_response" "api_erase_post_401" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "sxl2tx"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "401"
}

# __generated__ by Terraform from "h3e3y51de3/194l4t/GET"
resource "aws_api_gateway_method" "api_export_get" {
  api_key_required     = false
  authorization        = "COGNITO_USER_POOLS"
  authorization_scopes = []
  authorizer_id        = "vij8oi"
  http_method          = "GET"
  operation_name       = "get_export_api_export"
  region               = "eu-west-1"
  request_models       = {}
  request_parameters = {
    "method.request.querystring.format" = false
  }
  request_validator_id = "o1jd7m"
  resource_id          = "194l4t"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/ljgqvv/GET/403"
resource "aws_api_gateway_method_response" "api_files_get_403" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "ljgqvv"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "403"
}

# __generated__ by Terraform from "h3e3y51de3/jooh8q/OPTIONS"
resource "aws_api_gateway_method" "api_visit_notes_options" {
  api_key_required     = false
  authorization        = "NONE"
  authorization_scopes = []
  authorizer_id        = null
  http_method          = "OPTIONS"
  operation_name       = null
  region               = "eu-west-1"
  request_models       = {}
  request_parameters   = {}
  request_validator_id = null
  resource_id          = "jooh8q"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/ep95lq/GET/401"
resource "aws_api_gateway_method_response" "api_requests_request_id__get_401" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "ep95lq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "401"
}

# __generated__ by Terraform from "h3e3y51de3/4iapm0/GET"
resource "aws_api_gateway_method" "api_patients_patient_id__get" {
  api_key_required     = false
  authorization        = "COGNITO_USER_POOLS"
  authorization_scopes = []
  authorizer_id        = "vij8oi"
  http_method          = "GET"
  operation_name       = "get_patients_api_patients_patient_id"
  region               = "eu-west-1"
  request_models       = {}
  request_parameters = {
    "method.request.path.patient_id" = true
  }
  request_validator_id = "o1jd7m"
  resource_id          = "4iapm0"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/c9hd0q/POST"
resource "aws_api_gateway_integration" "api_visit_notes_patient_id__post" {
  cache_key_parameters    = []
  cache_namespace         = "i1zoa8"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "POST"
  integration_http_method = "POST"
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates       = {}
  resource_id             = "c9hd0q"
  response_transfer_mode  = "BUFFERED"
  rest_api_id             = "h3e3y51de3"
  timeout_milliseconds    = 29000
  type                    = "AWS_PROXY"
  uri                     = "arn:aws:apigateway:eu-west-1:lambda:path/2015-03-31/functions/arn:aws:lambda:eu-west-1:199329817097:function:securecare-visit-notes/invocations"
}

# __generated__ by Terraform from "h3e3y51de3/y117ym/PATCH/403"
resource "aws_api_gateway_method_response" "api_patients_me_patch_403" {
  http_method         = "PATCH"
  region              = "eu-west-1"
  resource_id         = "y117ym"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "403"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/PATCH"
resource "aws_api_gateway_method" "api_appointments_appointment_id__patch" {
  api_key_required     = false
  authorization        = "COGNITO_USER_POOLS"
  authorization_scopes = []
  authorizer_id        = "vij8oi"
  http_method          = "PATCH"
  operation_name       = "patch_appointments_api_appointments_appointment_id"
  region               = "eu-west-1"
  request_models = {
    "application/json" = "UpdateAppointment"
  }
  request_parameters = {
    "method.request.path.appointment_id" = true
  }
  request_validator_id = "o1jd7m"
  resource_id          = "1bmcxq"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/us25ig/POST/201"
resource "aws_api_gateway_method_response" "api_files_upload_url_post_201" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "us25ig"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "201"
}

# __generated__ by Terraform from "h3e3y51de3/kagd7e"
resource "aws_api_gateway_resource" "api_patients" {
  parent_id   = "fbnpnj"
  path_part   = "patients"
  region      = "eu-west-1"
  rest_api_id = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/gg9rui/GET"
resource "aws_api_gateway_method" "api_files_fileid_download_url_get" {
  api_key_required     = false
  authorization        = "COGNITO_USER_POOLS"
  authorization_scopes = []
  authorizer_id        = "vij8oi"
  http_method          = "GET"
  operation_name       = "get_files_api_files_fileId_download-url"
  region               = "eu-west-1"
  request_models       = {}
  request_parameters = {
    "method.request.path.fileId" = true
  }
  request_validator_id = "o1jd7m"
  resource_id          = "gg9rui"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/ga97su/OPTIONS"
resource "aws_api_gateway_method" "api_appointments_options" {
  api_key_required     = false
  authorization        = "NONE"
  authorization_scopes = []
  authorizer_id        = null
  http_method          = "OPTIONS"
  operation_name       = null
  region               = "eu-west-1"
  request_models       = {}
  request_parameters   = {}
  request_validator_id = null
  resource_id          = "ga97su"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/jooh8q/GET/429"
resource "aws_api_gateway_method_response" "api_visit_notes_get_429" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "jooh8q"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "429"
}

# __generated__ by Terraform from "h3e3y51de3/194l4t/GET/202"
resource "aws_api_gateway_method_response" "api_export_get_202" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "194l4t"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "202"
}

# __generated__ by Terraform from "h3e3y51de3/us25ig/OPTIONS/200"
resource "aws_api_gateway_method_response" "api_files_upload_url_options_200" {
  http_method     = "OPTIONS"
  region          = "eu-west-1"
  resource_id     = "us25ig"
  response_models = {}
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = false
    "method.response.header.Access-Control-Allow-Methods" = false
    "method.response.header.Access-Control-Allow-Origin"  = false
    "method.response.header.Cache-Control"                = false
    "method.response.header.Vary"                         = false
  }
  rest_api_id = "h3e3y51de3"
  status_code = "200"
}

# __generated__ by Terraform from "h3e3y51de3/ga97su/OPTIONS/200"
resource "aws_api_gateway_method_response" "api_appointments_options_200" {
  http_method     = "OPTIONS"
  region          = "eu-west-1"
  resource_id     = "ga97su"
  response_models = {}
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = false
    "method.response.header.Access-Control-Allow-Methods" = false
    "method.response.header.Access-Control-Allow-Origin"  = false
    "method.response.header.Cache-Control"                = false
    "method.response.header.Vary"                         = false
  }
  rest_api_id = "h3e3y51de3"
  status_code = "200"
}

# __generated__ by Terraform from "h3e3y51de3/ga97su/OPTIONS/200"
resource "aws_api_gateway_integration_response" "api_appointments_options_200" {
  content_handling = null
  http_method      = "OPTIONS"
  region           = "eu-west-1"
  resource_id      = "ga97su"
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = "'Content-Type,Authorization'"
    "method.response.header.Access-Control-Allow-Methods" = "'GET,POST,PATCH,DELETE,OPTIONS'"
    "method.response.header.Access-Control-Allow-Origin"  = "'https://outship.me'"
    "method.response.header.Cache-Control"                = "'no-store'"
    "method.response.header.Vary"                         = "'Origin'"
  }
  response_templates = {
    "application/json" = ""
  }
  rest_api_id       = "h3e3y51de3"
  selection_pattern = null
  status_code       = "200"
}

# __generated__ by Terraform from "h3e3y51de3/RequestUpload"
resource "aws_api_gateway_model" "requestupload" {
  content_type = "application/json"
  description  = null
  name         = "RequestUpload"
  region       = "eu-west-1"
  rest_api_id  = "h3e3y51de3"
  schema = jsonencode({
    properties = {
      contentType = {
        enum = ["application/pdf", "image/png", "image/jpeg"]
        type = "string"
      }
      fileName = {
        maxLength = 100
        minLength = 1
        type      = "string"
      }
      patient_id = {
        maxLength = 128
        minLength = 1
        type      = "string"
      }
      sizeBytes = {
        maximum = 10485760
        minimum = 1
        type    = "integer"
      }
    }
    required = ["contentType", "fileName", "patient_id", "sizeBytes"]
    title    = "RequestUpload"
    type     = "object"
  })
}

# __generated__ by Terraform from "h3e3y51de3/UpdateAppointment"
resource "aws_api_gateway_model" "updateappointment" {
  content_type = "application/json"
  description  = null
  name         = "UpdateAppointment"
  region       = "eu-west-1"
  rest_api_id  = "h3e3y51de3"
  schema = jsonencode({
    properties = {
      startsAt = {
        maxLength = 35
        minLength = 20
        type      = "string"
      }
      status = {
        enum = ["BOOKED", "CANCELLED", "COMPLETED"]
        type = "string"
      }
      visitType = {
        enum = ["consultation", "follow_up", "lab_visit"]
        type = "string"
      }
    }
    title = "UpdateAppointment"
    type  = "object"
  })
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/DELETE/400"
resource "aws_api_gateway_method_response" "api_appointments_appointment_id__delete_400" {
  http_method         = "DELETE"
  region              = "eu-west-1"
  resource_id         = "1bmcxq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "400"
}

# __generated__ by Terraform from "h3e3y51de3/ep95lq/OPTIONS"
resource "aws_api_gateway_method" "api_requests_request_id__options" {
  api_key_required     = false
  authorization        = "NONE"
  authorization_scopes = []
  authorizer_id        = null
  http_method          = "OPTIONS"
  operation_name       = null
  region               = "eu-west-1"
  request_models       = {}
  request_parameters = {
    "method.request.path.request_id" = true
  }
  request_validator_id = null
  resource_id          = "ep95lq"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/ga97su/GET/429"
resource "aws_api_gateway_method_response" "api_appointments_get_429" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "ga97su"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "429"
}

# __generated__ by Terraform from "h3e3y51de3/DEFAULT_5XX"
resource "aws_api_gateway_gateway_response" "default_5xx" {
  region = "eu-west-1"
  response_parameters = {
    "gatewayresponse.header.Access-Control-Allow-Headers" = "'Content-Type,Authorization'"
    "gatewayresponse.header.Access-Control-Allow-Methods" = "'GET,POST,PATCH,DELETE,OPTIONS'"
    "gatewayresponse.header.Access-Control-Allow-Origin"  = "'https://outship.me'"
    "gatewayresponse.header.Cache-Control"                = "'no-store'"
    "gatewayresponse.header.Vary"                         = "'Origin'"
  }
  response_templates = {
    "application/json" = "{\"error\":{\"code\":\"$context.error.responseType\",\"message\":\"$util.escapeJavaScript($context.error.messageString)\",\"requestId\":\"$context.requestId\"}}"
  }
  response_type = "DEFAULT_5XX"
  rest_api_id   = "h3e3y51de3"
  status_code   = null
}

# __generated__ by Terraform from "h3e3y51de3/xlnafb/GET/403"
resource "aws_api_gateway_method_response" "api_audit_get_403" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "xlnafb"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "403"
}

# __generated__ by Terraform from "h3e3y51de3/y117ym/PATCH"
resource "aws_api_gateway_integration" "api_patients_me_patch" {
  cache_key_parameters    = []
  cache_namespace         = "hyr1jo"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "PATCH"
  integration_http_method = "POST"
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates       = {}
  resource_id             = "y117ym"
  response_transfer_mode  = "BUFFERED"
  rest_api_id             = "h3e3y51de3"
  timeout_milliseconds    = 29000
  type                    = "AWS_PROXY"
  uri                     = "arn:aws:apigateway:eu-west-1:lambda:path/2015-03-31/functions/arn:aws:lambda:eu-west-1:199329817097:function:securecare-patients/invocations"
}

# __generated__ by Terraform from "h3e3y51de3/sxl2tx/OPTIONS"
resource "aws_api_gateway_method" "api_erase_options" {
  api_key_required     = false
  authorization        = "NONE"
  authorization_scopes = []
  authorizer_id        = null
  http_method          = "OPTIONS"
  operation_name       = null
  region               = "eu-west-1"
  request_models       = {}
  request_parameters   = {}
  request_validator_id = null
  resource_id          = "sxl2tx"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/ga97su/OPTIONS"
resource "aws_api_gateway_integration" "api_appointments_options" {
  cache_key_parameters    = []
  cache_namespace         = "cna4zt"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "OPTIONS"
  integration_http_method = null
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates = {
    "application/json" = "{\"statusCode\":200}"
  }
  resource_id            = "ga97su"
  response_transfer_mode = "BUFFERED"
  rest_api_id            = "h3e3y51de3"
  timeout_milliseconds   = 29000
  type                   = "MOCK"
  uri                    = null
}

# __generated__ by Terraform from "h3e3y51de3/4ahapg/DELETE"
resource "aws_api_gateway_integration" "api_assignments_patient_id__delete" {
  cache_key_parameters    = []
  cache_namespace         = "smxv5n"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "DELETE"
  integration_http_method = "POST"
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates       = {}
  resource_id             = "4ahapg"
  response_transfer_mode  = "BUFFERED"
  rest_api_id             = "h3e3y51de3"
  timeout_milliseconds    = 29000
  type                    = "AWS_PROXY"
  uri                     = "arn:aws:apigateway:eu-west-1:lambda:path/2015-03-31/functions/arn:aws:lambda:eu-west-1:199329817097:function:securecare-assignments/invocations"
}

# __generated__ by Terraform from "h3e3y51de3/sxl2tx/POST/500"
resource "aws_api_gateway_method_response" "api_erase_post_500" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "sxl2tx"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "500"
}

# __generated__ by Terraform from "h3e3y51de3/jooh8q/GET/500"
resource "aws_api_gateway_method_response" "api_visit_notes_get_500" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "jooh8q"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "500"
}

# __generated__ by Terraform from "h3e3y51de3/y117ym/OPTIONS"
resource "aws_api_gateway_method" "api_patients_me_options" {
  api_key_required     = false
  authorization        = "NONE"
  authorization_scopes = []
  authorizer_id        = null
  http_method          = "OPTIONS"
  operation_name       = null
  region               = "eu-west-1"
  request_models       = {}
  request_parameters   = {}
  request_validator_id = null
  resource_id          = "y117ym"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/ep95lq/GET"
resource "aws_api_gateway_method" "api_requests_request_id__get" {
  api_key_required     = false
  authorization        = "COGNITO_USER_POOLS"
  authorization_scopes = []
  authorizer_id        = "vij8oi"
  http_method          = "GET"
  operation_name       = "get_export_api_requests_request_id"
  region               = "eu-west-1"
  request_models       = {}
  request_parameters = {
    "method.request.path.request_id" = true
  }
  request_validator_id = "o1jd7m"
  resource_id          = "ep95lq"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/PATCH/401"
resource "aws_api_gateway_method_response" "api_appointments_appointment_id__patch_401" {
  http_method         = "PATCH"
  region              = "eu-west-1"
  resource_id         = "1bmcxq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "401"
}

# __generated__ by Terraform from "h3e3y51de3/DEFAULT_4XX"
resource "aws_api_gateway_gateway_response" "default_4xx" {
  region = "eu-west-1"
  response_parameters = {
    "gatewayresponse.header.Access-Control-Allow-Headers" = "'Content-Type,Authorization'"
    "gatewayresponse.header.Access-Control-Allow-Methods" = "'GET,POST,PATCH,DELETE,OPTIONS'"
    "gatewayresponse.header.Access-Control-Allow-Origin"  = "'https://outship.me'"
    "gatewayresponse.header.Cache-Control"                = "'no-store'"
    "gatewayresponse.header.Vary"                         = "'Origin'"
  }
  response_templates = {
    "application/json" = "{\"error\":{\"code\":\"$context.error.responseType\",\"message\":\"$util.escapeJavaScript($context.error.messageString)\",\"requestId\":\"$context.requestId\"}}"
  }
  response_type = "DEFAULT_4XX"
  rest_api_id   = "h3e3y51de3"
  status_code   = null
}

# __generated__ by Terraform from "h3e3y51de3/y117ym/GET"
resource "aws_api_gateway_method" "api_patients_me_get" {
  api_key_required     = false
  authorization        = "COGNITO_USER_POOLS"
  authorization_scopes = []
  authorizer_id        = "vij8oi"
  http_method          = "GET"
  operation_name       = "get_patients_api_patients_me"
  region               = "eu-west-1"
  request_models       = {}
  request_parameters   = {}
  request_validator_id = "o1jd7m"
  resource_id          = "y117ym"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/9ic3cw/GET/400"
resource "aws_api_gateway_method_response" "api_assignments_get_400" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "9ic3cw"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "400"
}

# __generated__ by Terraform from "h3e3y51de3/c9hd0q/POST/400"
resource "aws_api_gateway_method_response" "api_visit_notes_patient_id__post_400" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "c9hd0q"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "400"
}

# __generated__ by Terraform from "h3e3y51de3/c9hd0q"
resource "aws_api_gateway_resource" "api_visit_notes_patient_id" {
  parent_id   = "jooh8q"
  path_part   = "{patient_id}"
  region      = "eu-west-1"
  rest_api_id = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/4ahapg/DELETE/204"
resource "aws_api_gateway_method_response" "api_assignments_patient_id__delete_204" {
  http_method         = "DELETE"
  region              = "eu-west-1"
  resource_id         = "4ahapg"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "204"
}

# __generated__ by Terraform from "h3e3y51de3/194l4t"
resource "aws_api_gateway_resource" "api_export" {
  parent_id   = "fbnpnj"
  path_part   = "export"
  region      = "eu-west-1"
  rest_api_id = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/9ic3cw/GET"
resource "aws_api_gateway_method" "api_assignments_get" {
  api_key_required     = false
  authorization        = "COGNITO_USER_POOLS"
  authorization_scopes = []
  authorizer_id        = "vij8oi"
  http_method          = "GET"
  operation_name       = "get_assignments_api_assignments"
  region               = "eu-west-1"
  request_models       = {}
  request_parameters = {
    "method.request.querystring.patient_id" = false
  }
  request_validator_id = "o1jd7m"
  resource_id          = "9ic3cw"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/ep95lq/OPTIONS/200"
resource "aws_api_gateway_method_response" "api_requests_request_id__options_200" {
  http_method     = "OPTIONS"
  region          = "eu-west-1"
  resource_id     = "ep95lq"
  response_models = {}
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = false
    "method.response.header.Access-Control-Allow-Methods" = false
    "method.response.header.Access-Control-Allow-Origin"  = false
    "method.response.header.Cache-Control"                = false
    "method.response.header.Vary"                         = false
  }
  rest_api_id = "h3e3y51de3"
  status_code = "200"
}

# __generated__ by Terraform from "h3e3y51de3/us25ig/POST/400"
resource "aws_api_gateway_method_response" "api_files_upload_url_post_400" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "us25ig"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "400"
}

# __generated__ by Terraform from "h3e3y51de3/dev"
resource "aws_api_gateway_stage" "dev" {
  cache_cluster_enabled = false
  cache_cluster_size    = null
  client_certificate_id = null
  deployment_id         = "82ns75"
  description           = null
  documentation_version = null
  region                = "eu-west-1"
  rest_api_id           = "h3e3y51de3"
  stage_name            = "dev"
  tags                  = {}
  tags_all              = {}
  variables             = {}
  xray_tracing_enabled  = false
}

# __generated__ by Terraform from "h3e3y51de3/y117ym/GET/200"
resource "aws_api_gateway_method_response" "api_patients_me_get_200" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "y117ym"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "200"
}

# __generated__ by Terraform from "h3e3y51de3/CreateVisitNote"
resource "aws_api_gateway_model" "createvisitnote" {
  content_type = "application/json"
  description  = null
  name         = "CreateVisitNote"
  region       = "eu-west-1"
  rest_api_id  = "h3e3y51de3"
  schema = jsonencode({
    properties = {
      note = {
        maxLength = 5000
        minLength = 1
        type      = "string"
      }
      title = {
        maxLength = 120
        minLength = 1
        type      = "string"
      }
    }
    required = ["note", "title"]
    title    = "CreateVisitNote"
    type     = "object"
  })
}

# __generated__ by Terraform from "h3e3y51de3/c9hd0q/POST/403"
resource "aws_api_gateway_method_response" "api_visit_notes_patient_id__post_403" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "c9hd0q"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "403"
}

# __generated__ by Terraform from "h3e3y51de3/us25ig/POST/403"
resource "aws_api_gateway_method_response" "api_files_upload_url_post_403" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "us25ig"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "403"
}

# __generated__ by Terraform from "h3e3y51de3/ljgqvv/GET/401"
resource "aws_api_gateway_method_response" "api_files_get_401" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "ljgqvv"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "401"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/DELETE/404"
resource "aws_api_gateway_method_response" "api_appointments_appointment_id__delete_404" {
  http_method         = "DELETE"
  region              = "eu-west-1"
  resource_id         = "1bmcxq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "404"
}

# __generated__ by Terraform from "h3e3y51de3/sxl2tx/POST"
resource "aws_api_gateway_method" "api_erase_post" {
  api_key_required     = false
  authorization        = "COGNITO_USER_POOLS"
  authorization_scopes = []
  authorizer_id        = "vij8oi"
  http_method          = "POST"
  operation_name       = "post_erase_api_erase"
  region               = "eu-west-1"
  request_models = {
    "application/json" = "EraseRequest"
  }
  request_parameters   = {}
  request_validator_id = "o1jd7m"
  resource_id          = "sxl2tx"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/y117ym/GET/429"
resource "aws_api_gateway_method_response" "api_patients_me_get_429" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "y117ym"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "429"
}

# __generated__ by Terraform from "h3e3y51de3/4ahapg/DELETE/400"
resource "aws_api_gateway_method_response" "api_assignments_patient_id__delete_400" {
  http_method         = "DELETE"
  region              = "eu-west-1"
  resource_id         = "4ahapg"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "400"
}

# __generated__ by Terraform from "h3e3y51de3/xlnafb"
resource "aws_api_gateway_resource" "api_audit" {
  parent_id   = "fbnpnj"
  path_part   = "audit"
  region      = "eu-west-1"
  rest_api_id = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/gg9rui/GET/429"
resource "aws_api_gateway_method_response" "api_files_fileid_download_url_get_429" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "gg9rui"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "429"
}

# __generated__ by Terraform from "h3e3y51de3/ep95lq/OPTIONS"
resource "aws_api_gateway_integration" "api_requests_request_id__options" {
  cache_key_parameters    = []
  cache_namespace         = "65k7gw"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "OPTIONS"
  integration_http_method = null
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates = {
    "application/json" = "{\"statusCode\":200}"
  }
  resource_id            = "ep95lq"
  response_transfer_mode = "BUFFERED"
  rest_api_id            = "h3e3y51de3"
  timeout_milliseconds   = 29000
  type                   = "MOCK"
  uri                    = null
}

# __generated__ by Terraform from "h3e3y51de3/gg9rui/OPTIONS/200"
resource "aws_api_gateway_method_response" "api_files_fileid_download_url_options_200" {
  http_method     = "OPTIONS"
  region          = "eu-west-1"
  resource_id     = "gg9rui"
  response_models = {}
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = false
    "method.response.header.Access-Control-Allow-Methods" = false
    "method.response.header.Access-Control-Allow-Origin"  = false
    "method.response.header.Cache-Control"                = false
    "method.response.header.Vary"                         = false
  }
  rest_api_id = "h3e3y51de3"
  status_code = "200"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/GET/200"
resource "aws_api_gateway_method_response" "api_appointments_appointment_id__get_200" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "1bmcxq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "200"
}

# __generated__ by Terraform from "h3e3y51de3/sxl2tx/POST/429"
resource "aws_api_gateway_method_response" "api_erase_post_429" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "sxl2tx"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "429"
}

# __generated__ by Terraform from "h3e3y51de3/9ic3cw/OPTIONS/200"
resource "aws_api_gateway_method_response" "api_assignments_options_200" {
  http_method     = "OPTIONS"
  region          = "eu-west-1"
  resource_id     = "9ic3cw"
  response_models = {}
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = false
    "method.response.header.Access-Control-Allow-Methods" = false
    "method.response.header.Access-Control-Allow-Origin"  = false
    "method.response.header.Cache-Control"                = false
    "method.response.header.Vary"                         = false
  }
  rest_api_id = "h3e3y51de3"
  status_code = "200"
}

# __generated__ by Terraform from "h3e3y51de3/9ic3cw/POST/401"
resource "aws_api_gateway_method_response" "api_assignments_post_401" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "9ic3cw"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "401"
}

# __generated__ by Terraform from "h3e3y51de3/4iapm0/OPTIONS/200"
resource "aws_api_gateway_integration_response" "api_patients_patient_id__options_200" {
  content_handling = null
  http_method      = "OPTIONS"
  region           = "eu-west-1"
  resource_id      = "4iapm0"
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = "'Content-Type,Authorization'"
    "method.response.header.Access-Control-Allow-Methods" = "'GET,POST,PATCH,DELETE,OPTIONS'"
    "method.response.header.Access-Control-Allow-Origin"  = "'https://outship.me'"
    "method.response.header.Cache-Control"                = "'no-store'"
    "method.response.header.Vary"                         = "'Origin'"
  }
  response_templates = {
    "application/json" = ""
  }
  rest_api_id       = "h3e3y51de3"
  selection_pattern = null
  status_code       = "200"
}

# __generated__ by Terraform from "h3e3y51de3/gg9rui/OPTIONS/200"
resource "aws_api_gateway_integration_response" "api_files_fileid_download_url_options_200" {
  content_handling = null
  http_method      = "OPTIONS"
  region           = "eu-west-1"
  resource_id      = "gg9rui"
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = "'Content-Type,Authorization'"
    "method.response.header.Access-Control-Allow-Methods" = "'GET,POST,PATCH,DELETE,OPTIONS'"
    "method.response.header.Access-Control-Allow-Origin"  = "'https://outship.me'"
    "method.response.header.Cache-Control"                = "'no-store'"
    "method.response.header.Vary"                         = "'Origin'"
  }
  response_templates = {
    "application/json" = ""
  }
  rest_api_id       = "h3e3y51de3"
  selection_pattern = null
  status_code       = "200"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/DELETE/200"
resource "aws_api_gateway_method_response" "api_appointments_appointment_id__delete_200" {
  http_method         = "DELETE"
  region              = "eu-west-1"
  resource_id         = "1bmcxq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "200"
}

# __generated__ by Terraform from "h3e3y51de3/c9hd0q/POST/401"
resource "aws_api_gateway_method_response" "api_visit_notes_patient_id__post_401" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "c9hd0q"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "401"
}

# __generated__ by Terraform from "h3e3y51de3/9ic3cw/GET"
resource "aws_api_gateway_integration" "api_assignments_get" {
  cache_key_parameters    = []
  cache_namespace         = "y3efxd"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "GET"
  integration_http_method = "POST"
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates       = {}
  resource_id             = "9ic3cw"
  response_transfer_mode  = "BUFFERED"
  rest_api_id             = "h3e3y51de3"
  timeout_milliseconds    = 29000
  type                    = "AWS_PROXY"
  uri                     = "arn:aws:apigateway:eu-west-1:lambda:path/2015-03-31/functions/arn:aws:lambda:eu-west-1:199329817097:function:securecare-assignments/invocations"
}

# __generated__ by Terraform from "h3e3y51de3/ljgqvv/GET/429"
resource "aws_api_gateway_method_response" "api_files_get_429" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "ljgqvv"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "429"
}

# __generated__ by Terraform from "h3e3y51de3/ga97su/GET"
resource "aws_api_gateway_integration" "api_appointments_get" {
  cache_key_parameters    = []
  cache_namespace         = "cna4zt"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "GET"
  integration_http_method = "POST"
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates       = {}
  resource_id             = "ga97su"
  response_transfer_mode  = "BUFFERED"
  rest_api_id             = "h3e3y51de3"
  timeout_milliseconds    = 29000
  type                    = "AWS_PROXY"
  uri                     = "arn:aws:apigateway:eu-west-1:lambda:path/2015-03-31/functions/arn:aws:lambda:eu-west-1:199329817097:function:securecare-appointments/invocations"
}

# __generated__ by Terraform from "h3e3y51de3/9ic3cw"
resource "aws_api_gateway_resource" "api_assignments" {
  parent_id   = "fbnpnj"
  path_part   = "assignments"
  region      = "eu-west-1"
  rest_api_id = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/jooh8q/OPTIONS/200"
resource "aws_api_gateway_method_response" "api_visit_notes_options_200" {
  http_method     = "OPTIONS"
  region          = "eu-west-1"
  resource_id     = "jooh8q"
  response_models = {}
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = false
    "method.response.header.Access-Control-Allow-Methods" = false
    "method.response.header.Access-Control-Allow-Origin"  = false
    "method.response.header.Cache-Control"                = false
    "method.response.header.Vary"                         = false
  }
  rest_api_id = "h3e3y51de3"
  status_code = "200"
}

# __generated__ by Terraform from "h3e3y51de3/y117ym/PATCH"
resource "aws_api_gateway_method" "api_patients_me_patch" {
  api_key_required     = false
  authorization        = "COGNITO_USER_POOLS"
  authorization_scopes = []
  authorizer_id        = "vij8oi"
  http_method          = "PATCH"
  operation_name       = "patch_patients_api_patients_me"
  region               = "eu-west-1"
  request_models = {
    "application/json" = "UpdatePatientProfile"
  }
  request_parameters   = {}
  request_validator_id = "o1jd7m"
  resource_id          = "y117ym"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/ljgqvv/OPTIONS"
resource "aws_api_gateway_method" "api_files_options" {
  api_key_required     = false
  authorization        = "NONE"
  authorization_scopes = []
  authorizer_id        = null
  http_method          = "OPTIONS"
  operation_name       = null
  region               = "eu-west-1"
  request_models       = {}
  request_parameters   = {}
  request_validator_id = null
  resource_id          = "ljgqvv"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/jooh8q/OPTIONS/200"
resource "aws_api_gateway_integration_response" "api_visit_notes_options_200" {
  content_handling = null
  http_method      = "OPTIONS"
  region           = "eu-west-1"
  resource_id      = "jooh8q"
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = "'Content-Type,Authorization'"
    "method.response.header.Access-Control-Allow-Methods" = "'GET,POST,PATCH,DELETE,OPTIONS'"
    "method.response.header.Access-Control-Allow-Origin"  = "'https://outship.me'"
    "method.response.header.Cache-Control"                = "'no-store'"
    "method.response.header.Vary"                         = "'Origin'"
  }
  response_templates = {
    "application/json" = ""
  }
  rest_api_id       = "h3e3y51de3"
  selection_pattern = null
  status_code       = "200"
}

# __generated__ by Terraform from "h3e3y51de3/ga97su/POST"
resource "aws_api_gateway_method" "api_appointments_post" {
  api_key_required     = false
  authorization        = "COGNITO_USER_POOLS"
  authorization_scopes = []
  authorizer_id        = "vij8oi"
  http_method          = "POST"
  operation_name       = "post_appointments_api_appointments"
  region               = "eu-west-1"
  request_models = {
    "application/json" = "CreateAppointment"
  }
  request_parameters   = {}
  request_validator_id = "o1jd7m"
  resource_id          = "ga97su"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/9oc3kd/GET/403"
resource "aws_api_gateway_method_response" "api_visit_notes_patient_id_note_id__get_403" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "9oc3kd"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "403"
}

# __generated__ by Terraform from "h3e3y51de3/jooh8q/GET/200"
resource "aws_api_gateway_method_response" "api_visit_notes_get_200" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "jooh8q"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "200"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/OPTIONS/200"
resource "aws_api_gateway_method_response" "api_appointments_appointment_id__options_200" {
  http_method     = "OPTIONS"
  region          = "eu-west-1"
  resource_id     = "1bmcxq"
  response_models = {}
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = false
    "method.response.header.Access-Control-Allow-Methods" = false
    "method.response.header.Access-Control-Allow-Origin"  = false
    "method.response.header.Cache-Control"                = false
    "method.response.header.Vary"                         = false
  }
  rest_api_id = "h3e3y51de3"
  status_code = "200"
}

# __generated__ by Terraform from "h3e3y51de3/194l4t/GET/200"
resource "aws_api_gateway_method_response" "api_export_get_200" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "194l4t"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "200"
}

# __generated__ by Terraform from "h3e3y51de3/jooh8q/GET"
resource "aws_api_gateway_integration" "api_visit_notes_get" {
  cache_key_parameters    = []
  cache_namespace         = "rf7vmp"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "GET"
  integration_http_method = "POST"
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates       = {}
  resource_id             = "jooh8q"
  response_transfer_mode  = "BUFFERED"
  rest_api_id             = "h3e3y51de3"
  timeout_milliseconds    = 29000
  type                    = "AWS_PROXY"
  uri                     = "arn:aws:apigateway:eu-west-1:lambda:path/2015-03-31/functions/arn:aws:lambda:eu-west-1:199329817097:function:securecare-visit-notes/invocations"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/DELETE/429"
resource "aws_api_gateway_method_response" "api_appointments_appointment_id__delete_429" {
  http_method         = "DELETE"
  region              = "eu-west-1"
  resource_id         = "1bmcxq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "429"
}

# __generated__ by Terraform from "h3e3y51de3/ep95lq/GET/200"
resource "aws_api_gateway_method_response" "api_requests_request_id__get_200" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "ep95lq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "200"
}

# __generated__ by Terraform from "h3e3y51de3/9oc3kd/OPTIONS"
resource "aws_api_gateway_integration" "api_visit_notes_patient_id_note_id__options" {
  cache_key_parameters    = []
  cache_namespace         = "ji9ni3"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "OPTIONS"
  integration_http_method = null
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates = {
    "application/json" = "{\"statusCode\":200}"
  }
  resource_id            = "9oc3kd"
  response_transfer_mode = "BUFFERED"
  rest_api_id            = "h3e3y51de3"
  timeout_milliseconds   = 29000
  type                   = "MOCK"
  uri                    = null
}

# __generated__ by Terraform from "h3e3y51de3/9oc3kd/GET/200"
resource "aws_api_gateway_method_response" "api_visit_notes_patient_id_note_id__get_200" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "9oc3kd"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "200"
}

# __generated__ by Terraform from "h3e3y51de3/9ic3cw/POST/201"
resource "aws_api_gateway_method_response" "api_assignments_post_201" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "9ic3cw"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "201"
}

# __generated__ by Terraform from "h3e3y51de3/gg9rui/OPTIONS"
resource "aws_api_gateway_integration" "api_files_fileid_download_url_options" {
  cache_key_parameters    = []
  cache_namespace         = "6mvnjh"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "OPTIONS"
  integration_http_method = null
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates = {
    "application/json" = "{\"statusCode\":200}"
  }
  resource_id            = "gg9rui"
  response_transfer_mode = "BUFFERED"
  rest_api_id            = "h3e3y51de3"
  timeout_milliseconds   = 29000
  type                   = "MOCK"
  uri                    = null
}

# __generated__ by Terraform from "h3e3y51de3/y117ym/OPTIONS/200"
resource "aws_api_gateway_method_response" "api_patients_me_options_200" {
  http_method     = "OPTIONS"
  region          = "eu-west-1"
  resource_id     = "y117ym"
  response_models = {}
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = false
    "method.response.header.Access-Control-Allow-Methods" = false
    "method.response.header.Access-Control-Allow-Origin"  = false
    "method.response.header.Cache-Control"                = false
    "method.response.header.Vary"                         = false
  }
  rest_api_id = "h3e3y51de3"
  status_code = "200"
}

# __generated__ by Terraform from "h3e3y51de3/ga97su/GET/400"
resource "aws_api_gateway_method_response" "api_appointments_get_400" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "ga97su"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "400"
}

# __generated__ by Terraform from "h3e3y51de3/gg9rui/GET/403"
resource "aws_api_gateway_method_response" "api_files_fileid_download_url_get_403" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "gg9rui"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "403"
}

# __generated__ by Terraform from "h3e3y51de3/xlnafb/GET"
resource "aws_api_gateway_method" "api_audit_get" {
  api_key_required     = false
  authorization        = "COGNITO_USER_POOLS"
  authorization_scopes = []
  authorizer_id        = "vij8oi"
  http_method          = "GET"
  operation_name       = "get_audit_api_audit"
  region               = "eu-west-1"
  request_models       = {}
  request_parameters = {
    "method.request.querystring.day"        = false
    "method.request.querystring.limit"      = false
    "method.request.querystring.nextToken"  = false
    "method.request.querystring.patient_id" = false
  }
  request_validator_id = "o1jd7m"
  resource_id          = "xlnafb"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/c9hd0q/OPTIONS"
resource "aws_api_gateway_integration" "api_visit_notes_patient_id__options" {
  cache_key_parameters    = []
  cache_namespace         = "i1zoa8"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "OPTIONS"
  integration_http_method = null
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates = {
    "application/json" = "{\"statusCode\":200}"
  }
  resource_id            = "c9hd0q"
  response_transfer_mode = "BUFFERED"
  rest_api_id            = "h3e3y51de3"
  timeout_milliseconds   = 29000
  type                   = "MOCK"
  uri                    = null
}

# __generated__ by Terraform from "h3e3y51de3/sxl2tx/POST/400"
resource "aws_api_gateway_method_response" "api_erase_post_400" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "sxl2tx"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "400"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/PATCH"
resource "aws_api_gateway_integration" "api_appointments_appointment_id__patch" {
  cache_key_parameters    = []
  cache_namespace         = "32sre6"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "PATCH"
  integration_http_method = "POST"
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates       = {}
  resource_id             = "1bmcxq"
  response_transfer_mode  = "BUFFERED"
  rest_api_id             = "h3e3y51de3"
  timeout_milliseconds    = 29000
  type                    = "AWS_PROXY"
  uri                     = "arn:aws:apigateway:eu-west-1:lambda:path/2015-03-31/functions/arn:aws:lambda:eu-west-1:199329817097:function:securecare-appointments/invocations"
}

# __generated__ by Terraform from "h3e3y51de3/xlnafb/OPTIONS/200"
resource "aws_api_gateway_method_response" "api_audit_options_200" {
  http_method     = "OPTIONS"
  region          = "eu-west-1"
  resource_id     = "xlnafb"
  response_models = {}
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = false
    "method.response.header.Access-Control-Allow-Methods" = false
    "method.response.header.Access-Control-Allow-Origin"  = false
    "method.response.header.Cache-Control"                = false
    "method.response.header.Vary"                         = false
  }
  rest_api_id = "h3e3y51de3"
  status_code = "200"
}

# __generated__ by Terraform from "h3e3y51de3/9ic3cw/POST/500"
resource "aws_api_gateway_method_response" "api_assignments_post_500" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "9ic3cw"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "500"
}

# __generated__ by Terraform from "h3e3y51de3/c9hd0q/POST/201"
resource "aws_api_gateway_method_response" "api_visit_notes_patient_id__post_201" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "c9hd0q"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "201"
}

# __generated__ by Terraform from "h3e3y51de3/gg9rui/GET/409"
resource "aws_api_gateway_method_response" "api_files_fileid_download_url_get_409" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "gg9rui"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "409"
}

# __generated__ by Terraform from "h3e3y51de3/9oc3kd/GET"
resource "aws_api_gateway_integration" "api_visit_notes_patient_id_note_id__get" {
  cache_key_parameters    = []
  cache_namespace         = "ji9ni3"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "GET"
  integration_http_method = "POST"
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates       = {}
  resource_id             = "9oc3kd"
  response_transfer_mode  = "BUFFERED"
  rest_api_id             = "h3e3y51de3"
  timeout_milliseconds    = 29000
  type                    = "AWS_PROXY"
  uri                     = "arn:aws:apigateway:eu-west-1:lambda:path/2015-03-31/functions/arn:aws:lambda:eu-west-1:199329817097:function:securecare-visit-notes/invocations"
}

# __generated__ by Terraform from "h3e3y51de3/us25ig/OPTIONS"
resource "aws_api_gateway_method" "api_files_upload_url_options" {
  api_key_required     = false
  authorization        = "NONE"
  authorization_scopes = []
  authorizer_id        = null
  http_method          = "OPTIONS"
  operation_name       = null
  region               = "eu-west-1"
  request_models       = {}
  request_parameters   = {}
  request_validator_id = null
  resource_id          = "us25ig"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/PATCH/200"
resource "aws_api_gateway_method_response" "api_appointments_appointment_id__patch_200" {
  http_method         = "PATCH"
  region              = "eu-west-1"
  resource_id         = "1bmcxq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "200"
}

# __generated__ by Terraform from "h3e3y51de3/sxl2tx/POST"
resource "aws_api_gateway_integration" "api_erase_post" {
  cache_key_parameters    = []
  cache_namespace         = "qeo8z0"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "POST"
  integration_http_method = "POST"
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates       = {}
  resource_id             = "sxl2tx"
  response_transfer_mode  = "BUFFERED"
  rest_api_id             = "h3e3y51de3"
  timeout_milliseconds    = 29000
  type                    = "AWS_PROXY"
  uri                     = "arn:aws:apigateway:eu-west-1:lambda:path/2015-03-31/functions/arn:aws:lambda:eu-west-1:199329817097:function:securecare-erase/invocations"
}

# __generated__ by Terraform from "h3e3y51de3/4ahapg/OPTIONS"
resource "aws_api_gateway_method" "api_assignments_patient_id__options" {
  api_key_required     = false
  authorization        = "NONE"
  authorization_scopes = []
  authorizer_id        = null
  http_method          = "OPTIONS"
  operation_name       = null
  region               = "eu-west-1"
  request_models       = {}
  request_parameters = {
    "method.request.path.patient_id" = true
  }
  request_validator_id = null
  resource_id          = "4ahapg"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/ljgqvv/OPTIONS/200"
resource "aws_api_gateway_method_response" "api_files_options_200" {
  http_method     = "OPTIONS"
  region          = "eu-west-1"
  resource_id     = "ljgqvv"
  response_models = {}
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = false
    "method.response.header.Access-Control-Allow-Methods" = false
    "method.response.header.Access-Control-Allow-Origin"  = false
    "method.response.header.Cache-Control"                = false
    "method.response.header.Vary"                         = false
  }
  rest_api_id = "h3e3y51de3"
  status_code = "200"
}

# __generated__ by Terraform from "h3e3y51de3/ep95lq"
resource "aws_api_gateway_resource" "api_requests_request_id" {
  parent_id   = "hurm2t"
  path_part   = "{request_id}"
  region      = "eu-west-1"
  rest_api_id = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/9ic3cw/GET/403"
resource "aws_api_gateway_method_response" "api_assignments_get_403" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "9ic3cw"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "403"
}

# __generated__ by Terraform from "h3e3y51de3/194l4t/GET/429"
resource "aws_api_gateway_method_response" "api_export_get_429" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "194l4t"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "429"
}

# __generated__ by Terraform from "h3e3y51de3/cahpn7/OPTIONS"
resource "aws_api_gateway_integration" "api_clinicians_options" {
  cache_key_parameters    = []
  cache_namespace         = "y1uljn"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "OPTIONS"
  integration_http_method = null
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates = {
    "application/json" = "{\"statusCode\":200}"
  }
  resource_id            = "cahpn7"
  response_transfer_mode = "BUFFERED"
  rest_api_id            = "h3e3y51de3"
  timeout_milliseconds   = 29000
  type                   = "MOCK"
  uri                    = null
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/DELETE/403"
resource "aws_api_gateway_method_response" "api_appointments_appointment_id__delete_403" {
  http_method         = "DELETE"
  region              = "eu-west-1"
  resource_id         = "1bmcxq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "403"
}

# __generated__ by Terraform from "h3e3y51de3/ljgqvv/GET"
resource "aws_api_gateway_integration" "api_files_get" {
  cache_key_parameters    = []
  cache_namespace         = "4k3lj5"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "GET"
  integration_http_method = "POST"
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates       = {}
  resource_id             = "ljgqvv"
  response_transfer_mode  = "BUFFERED"
  rest_api_id             = "h3e3y51de3"
  timeout_milliseconds    = 29000
  type                    = "AWS_PROXY"
  uri                     = "arn:aws:apigateway:eu-west-1:lambda:path/2015-03-31/functions/arn:aws:lambda:eu-west-1:199329817097:function:securecare-files/invocations"
}

# __generated__ by Terraform from "h3e3y51de3/jooh8q/GET/401"
resource "aws_api_gateway_method_response" "api_visit_notes_get_401" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "jooh8q"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "401"
}

# __generated__ by Terraform from "h3e3y51de3/ljgqvv/OPTIONS"
resource "aws_api_gateway_integration" "api_files_options" {
  cache_key_parameters    = []
  cache_namespace         = "4k3lj5"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "OPTIONS"
  integration_http_method = null
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates = {
    "application/json" = "{\"statusCode\":200}"
  }
  resource_id            = "ljgqvv"
  response_transfer_mode = "BUFFERED"
  rest_api_id            = "h3e3y51de3"
  timeout_milliseconds   = 29000
  type                   = "MOCK"
  uri                    = null
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/GET/429"
resource "aws_api_gateway_method_response" "api_appointments_appointment_id__get_429" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "1bmcxq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "429"
}

# __generated__ by Terraform from "h3e3y51de3/4iapm0"
resource "aws_api_gateway_resource" "api_patients_patient_id" {
  parent_id   = "kagd7e"
  path_part   = "{patient_id}"
  region      = "eu-west-1"
  rest_api_id = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/sxl2tx/POST/202"
resource "aws_api_gateway_method_response" "api_erase_post_202" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "sxl2tx"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "202"
}

# __generated__ by Terraform from "h3e3y51de3/fbnpnj"
resource "aws_api_gateway_resource" "api" {
  parent_id   = "bmo2q232o1"
  path_part   = "api"
  region      = "eu-west-1"
  rest_api_id = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/y117ym/GET/401"
resource "aws_api_gateway_method_response" "api_patients_me_get_401" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "y117ym"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "401"
}

# __generated__ by Terraform from "h3e3y51de3/c9hd0q/OPTIONS/200"
resource "aws_api_gateway_method_response" "api_visit_notes_patient_id__options_200" {
  http_method     = "OPTIONS"
  region          = "eu-west-1"
  resource_id     = "c9hd0q"
  response_models = {}
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = false
    "method.response.header.Access-Control-Allow-Methods" = false
    "method.response.header.Access-Control-Allow-Origin"  = false
    "method.response.header.Cache-Control"                = false
    "method.response.header.Vary"                         = false
  }
  rest_api_id = "h3e3y51de3"
  status_code = "200"
}

# __generated__ by Terraform from "h3e3y51de3/4iapm0/GET/429"
resource "aws_api_gateway_method_response" "api_patients_patient_id__get_429" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "4iapm0"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "429"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/GET/400"
resource "aws_api_gateway_method_response" "api_appointments_appointment_id__get_400" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "1bmcxq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "400"
}

# __generated__ by Terraform from "h3e3y51de3/ga97su/GET/200"
resource "aws_api_gateway_method_response" "api_appointments_get_200" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "ga97su"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "200"
}

# __generated__ by Terraform from "h3e3y51de3/xlnafb/OPTIONS"
resource "aws_api_gateway_integration" "api_audit_options" {
  cache_key_parameters    = []
  cache_namespace         = "7te0a8"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "OPTIONS"
  integration_http_method = null
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates = {
    "application/json" = "{\"statusCode\":200}"
  }
  resource_id            = "xlnafb"
  response_transfer_mode = "BUFFERED"
  rest_api_id            = "h3e3y51de3"
  timeout_milliseconds   = 29000
  type                   = "MOCK"
  uri                    = null
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/PATCH/400"
resource "aws_api_gateway_method_response" "api_appointments_appointment_id__patch_400" {
  http_method         = "PATCH"
  region              = "eu-west-1"
  resource_id         = "1bmcxq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "400"
}

# __generated__ by Terraform from "h3e3y51de3/gg9rui/GET/401"
resource "aws_api_gateway_method_response" "api_files_fileid_download_url_get_401" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "gg9rui"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "401"
}

# __generated__ by Terraform from "h3e3y51de3/c9hd0q/POST/500"
resource "aws_api_gateway_method_response" "api_visit_notes_patient_id__post_500" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "c9hd0q"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "500"
}

# __generated__ by Terraform from "h3e3y51de3/us25ig/OPTIONS"
resource "aws_api_gateway_integration" "api_files_upload_url_options" {
  cache_key_parameters    = []
  cache_namespace         = "xvx3ig"
  connection_id           = null
  connection_type         = "INTERNET"
  content_handling        = null
  credentials             = null
  http_method             = "OPTIONS"
  integration_http_method = null
  integration_target      = null
  passthrough_behavior    = "WHEN_NO_MATCH"
  region                  = "eu-west-1"
  request_parameters      = {}
  request_templates = {
    "application/json" = "{\"statusCode\":200}"
  }
  resource_id            = "us25ig"
  response_transfer_mode = "BUFFERED"
  rest_api_id            = "h3e3y51de3"
  timeout_milliseconds   = 29000
  type                   = "MOCK"
  uri                    = null
}

# __generated__ by Terraform from "h3e3y51de3/y117ym/PATCH/400"
resource "aws_api_gateway_method_response" "api_patients_me_patch_400" {
  http_method         = "PATCH"
  region              = "eu-west-1"
  resource_id         = "y117ym"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "400"
}

# __generated__ by Terraform from "h3e3y51de3/4iapm0/GET/401"
resource "aws_api_gateway_method_response" "api_patients_patient_id__get_401" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "4iapm0"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "401"
}

# __generated__ by Terraform from "h3e3y51de3/ljgqvv/OPTIONS/200"
resource "aws_api_gateway_integration_response" "api_files_options_200" {
  content_handling = null
  http_method      = "OPTIONS"
  region           = "eu-west-1"
  resource_id      = "ljgqvv"
  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = "'Content-Type,Authorization'"
    "method.response.header.Access-Control-Allow-Methods" = "'GET,POST,PATCH,DELETE,OPTIONS'"
    "method.response.header.Access-Control-Allow-Origin"  = "'https://outship.me'"
    "method.response.header.Cache-Control"                = "'no-store'"
    "method.response.header.Vary"                         = "'Origin'"
  }
  response_templates = {
    "application/json" = ""
  }
  rest_api_id       = "h3e3y51de3"
  selection_pattern = null
  status_code       = "200"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq"
resource "aws_api_gateway_resource" "api_appointments_appointment_id" {
  parent_id   = "ga97su"
  path_part   = "{appointment_id}"
  region      = "eu-west-1"
  rest_api_id = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/us25ig/POST/401"
resource "aws_api_gateway_method_response" "api_files_upload_url_post_401" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "us25ig"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "401"
}

# __generated__ by Terraform from "h3e3y51de3/ga97su/GET/403"
resource "aws_api_gateway_method_response" "api_appointments_get_403" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "ga97su"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "403"
}

# __generated__ by Terraform from "h3e3y51de3/4iapm0/OPTIONS"
resource "aws_api_gateway_method" "api_patients_patient_id__options" {
  api_key_required     = false
  authorization        = "NONE"
  authorization_scopes = []
  authorizer_id        = null
  http_method          = "OPTIONS"
  operation_name       = null
  region               = "eu-west-1"
  request_models       = {}
  request_parameters = {
    "method.request.path.patient_id" = true
  }
  request_validator_id = null
  resource_id          = "4iapm0"
  rest_api_id          = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/9oc3kd"
resource "aws_api_gateway_resource" "api_visit_notes_patient_id_note_id" {
  parent_id   = "c9hd0q"
  path_part   = "{note_id}"
  region      = "eu-west-1"
  rest_api_id = "h3e3y51de3"
}

# __generated__ by Terraform from "h3e3y51de3/y117ym/PATCH/500"
resource "aws_api_gateway_method_response" "api_patients_me_patch_500" {
  http_method         = "PATCH"
  region              = "eu-west-1"
  resource_id         = "y117ym"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "500"
}

# __generated__ by Terraform from "h3e3y51de3/ga97su/POST/401"
resource "aws_api_gateway_method_response" "api_appointments_post_401" {
  http_method         = "POST"
  region              = "eu-west-1"
  resource_id         = "ga97su"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "401"
}

# __generated__ by Terraform from "h3e3y51de3/4iapm0/GET/403"
resource "aws_api_gateway_method_response" "api_patients_patient_id__get_403" {
  http_method         = "GET"
  region              = "eu-west-1"
  resource_id         = "4iapm0"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "403"
}

# __generated__ by Terraform from "h3e3y51de3/1bmcxq/DELETE/401"
resource "aws_api_gateway_method_response" "api_appointments_appointment_id__delete_401" {
  http_method         = "DELETE"
  region              = "eu-west-1"
  resource_id         = "1bmcxq"
  response_models     = {}
  response_parameters = {}
  rest_api_id         = "h3e3y51de3"
  status_code         = "401"
}

# __generated__ by Terraform from "h3e3y51de3/vij8oi"
resource "aws_api_gateway_authorizer" "securecare_cognito" {
  authorizer_credentials           = null
  authorizer_result_ttl_in_seconds = 300
  authorizer_uri                   = null
  identity_source                  = "method.request.header.Authorization"
  identity_validation_expression   = null
  name                             = "securecare-cognito"
  provider_arns                    = ["arn:aws:cognito-idp:eu-west-1:199329817097:userpool/eu-west-1_S51fCYW5c"]
  region                           = "eu-west-1"
  rest_api_id                      = "h3e3y51de3"
  type                             = "COGNITO_USER_POOLS"
}

# __generated__ by Terraform from "h3e3y51de3/9oc3kd/OPTIONS"
resource "aws_api_gateway_method" "api_visit_notes_patient_id_note_id__options" {
  api_key_required     = false
  authorization        = "NONE"
  authorization_scopes = []
  authorizer_id        = null
  http_method          = "OPTIONS"
  operation_name       = null
  region               = "eu-west-1"
  request_models       = {}
  request_parameters = {
    "method.request.path.note_id"    = true
    "method.request.path.patient_id" = true
  }
  request_validator_id = null
  resource_id          = "9oc3kd"
  rest_api_id          = "h3e3y51de3"
}
