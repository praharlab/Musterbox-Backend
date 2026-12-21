param(
  [ValidateRange(1, 65535)]
  [int]$DatabasePort = 5432,
  [ValidateRange(1, 65535)]
  [int]$HttpPort = 3000,
  [switch]$DatabaseSsl
)

$ErrorActionPreference = 'Stop'

$databaseUser = Read-Host 'Local PostgreSQL test user'
if ([string]::IsNullOrWhiteSpace($databaseUser)) {
  throw 'A local PostgreSQL test user is required.'
}

$securePassword = Read-Host 'Local PostgreSQL test password' -AsSecureString
if ($securePassword.Length -eq 0) {
  throw 'A local PostgreSQL test password is required.'
}
$passwordPointer = [IntPtr]::Zero
$plainPassword = $null
$exitCode = 1

try {
  $passwordPointer = [Runtime.InteropServices.Marshal]::SecureStringToBSTR(
    $securePassword
  )
  $plainPassword = [Runtime.InteropServices.Marshal]::PtrToStringBSTR(
    $passwordPointer
  )

  $env:NODE_ENV = 'development'
  $env:HOST = '127.0.0.1'
  $env:PORT = [string]$HttpPort
  $env:CORS_ORIGINS = "http://127.0.0.1:$HttpPort,http://localhost:$HttpPort"
  $env:DB_HOST = '127.0.0.1'
  $env:DB_PORT = [string]$DatabasePort
  $env:DB_DATABASE = 'musterbox_phase2_bootstrap_test'
  $env:DB_DIALECT = 'postgres'
  $env:DB_SSL = if ($DatabaseSsl) { 'true' } else { 'false' }
  $env:DB_USER = $databaseUser
  $env:DB_PASSWORD = $plainPassword
  $env:ENABLE_ERP_CRON = 'false'
  $secretBytes = New-Object byte[] 32
  $randomGenerator = [Security.Cryptography.RandomNumberGenerator]::Create()
  try {
    $randomGenerator.GetBytes($secretBytes)
  } finally {
    $randomGenerator.Dispose()
  }
  $env:SECRETKEY = [Convert]::ToBase64String($secretBytes)
  $env:SECRETKEYFORENCODING = 'LOCAL_RUNTIME_TEST_DISABLED'
  $env:PASSWORD = 'LOCAL_RUNTIME_TEST_DISABLED'
  $env:MUSTERBOX_DEFAULT_PRODUCT_MASTER_ID = 'LOCAL_RUNTIME_TEST_DISABLED'
  $env:MUSTERBOX_PRODUCTS_WITHOUT_SALARY = '9'

  $localHttpEndpoint = 'http://127.0.0.1:9/disabled'
  $localWsEndpoint = 'ws://127.0.0.1:9/disabled'
  $disabled = 'LOCAL_RUNTIME_TEST_DISABLED'

  $env:FIREBASE_SERVICE_ACCOUNT_JSON = 'null'
  $env:FIREBASE_IOS_SERVICE_ACCOUNT_JSON = 'null'
  $env:FIREBASE_SERVICE_ACCOUNT_PATH = $disabled
  $env:FIREBASE_IOS_SERVICE_ACCOUNT_PATH = $disabled

  $env:ERP_SERVER = '127.0.0.1'
  $env:ERP_PORT = '1'
  $env:ERP_USER = $disabled
  $env:ERP_PASSWORD = $disabled
  $env:ERP_DATABASE = $disabled

  $env:BIOMETRICS_SERVER = '127.0.0.1'
  $env:BIOMETRICS_PORT = '1'
  $env:BIOMETRICS_USER = $disabled
  $env:BIOMETRICS_PASSWORD = $disabled
  $env:BIOMETRICS_DATABASE_SELF = $disabled
  $env:BIOMETRICS_DATABASE_THIRD_PARTY = $disabled
  $env:BIOMETRIC_DEVICE_WS_URL = $localWsEndpoint

  $env:ETIMEOFFICE_BASE_URL = $localHttpEndpoint
  $env:ETIMEOFFICE_INOUT_AUTH = $disabled
  $env:ETIMEOFFICE_INOUT_PASSWORD = $disabled
  $env:ETIMEOFFICE_LASTPUNCH_AUTH = $disabled
  $env:ETIMEOFFICE_LASTPUNCH_PASSWORD = $disabled
  $env:HEERA_BIOMETRIC_BASE_URL = $localHttpEndpoint
  $env:HEERA_BIOMETRIC_USERNAME = $disabled
  $env:HEERA_BIOMETRIC_PASSWORD = $disabled
  $env:FAS_API_URL = $localHttpEndpoint
  $env:FACE_API_URL = $localHttpEndpoint

  $env:HOSTMAIL = '127.0.0.1'
  $env:SMTPUSEREMAIL = $disabled
  $env:USEREMAIL = $disabled
  $env:PASS = $disabled
  $env:GOOGLE_CLOUD_TRANSLATE_API_KEY = $disabled
  $env:PROJAPIURL = $localHttpEndpoint
  $env:PROJAPIKEY = $disabled
  $env:MARS_FORGOT_OTP_API = $localHttpEndpoint
  $env:MARS_FORGOT_OTP_API_KEY = $disabled
  $env:MARS_FORGOT_OTP_PEID = $disabled
  $env:MARS_FORGOT_OTP_CTID = $disabled
  $env:WINSTON_API_KEY = $disabled
  $env:APIURL = "http://127.0.0.1:$HttpPort/"
  $env:APP_URL = "http://127.0.0.1:$HttpPort/"
  $env:PREBOARDING_APP_URL = "http://127.0.0.1:$HttpPort/"
  $env:PROJECT_NAME = 'Musterbox Local Runtime Test'
  $env:CONVERT_NAME_TO_LOCAL_NAME = 'false'
  $env:PIH_MOBILE_VALIDATION = 'false'
  $env:OTHER_NUMBER_LABEL = 'Other Number'
  $env:SHOW_PAYROLL_FREQUENCY = 'false'
  $env:HTTP_UPSTREAM_TIMEOUT_MS = '1000'

  Set-Location (Split-Path -Parent $PSScriptRoot)
  Write-Host "Starting the local-only health test listener on 127.0.0.1:$HttpPort."
  Write-Host 'ERP cron and external integrations are disabled for this process.'
  $node = Get-Command node -ErrorAction Stop
  & $node.Source app.js
  $exitCode = $LASTEXITCODE
} finally {
  $env:DB_PASSWORD = $null
  $plainPassword = $null
  if ($passwordPointer -ne [IntPtr]::Zero) {
    [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($passwordPointer)
  }
  if ($securePassword) {
    $securePassword.Dispose()
  }
}

exit $exitCode
