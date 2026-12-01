# Runs the EduChat server on this machine against the Neon database, in
# production mode, so it behaves exactly like a deployed server without needing
# a paid host or a credit card.
#
# Usage (PowerShell, from the repository root):
#   .\run-server.ps1 -NeonHost "ep-xxxx.us-east-2.aws.neon.tech" -NeonPassword "...."
#
# Then, to reach it from a phone outside this Wi-Fi, expose port 8080 with a
# free tunnel (see DEPLOY_RENDER_NEON.md, section "بدون بطاقة ائتمان").

param(
  [Parameter(Mandatory = $true)][string]$NeonHost,
  [Parameter(Mandatory = $true)][string]$NeonPassword,
  [string]$NeonDb = 'neondb',
  [string]$NeonUser = 'neondb_owner',
  [int]$Port = 8080,
  [string]$PublicHost = ''
)

$ErrorActionPreference = 'Stop'

# Neon connection (direct endpoint, no "-pooler").
$env:SERVERPOD_DATABASE_HOST = $NeonHost
$env:SERVERPOD_DATABASE_PORT = '5432'
$env:SERVERPOD_DATABASE_NAME = $NeonDb
$env:SERVERPOD_DATABASE_USER = $NeonUser
$env:SERVERPOD_DATABASE_REQUIRE_SSL = 'true'
$env:SERVERPOD_PASSWORD_database = $NeonPassword

# Listen on the local port; public host stays localhost unless a tunnel gives us
# a real hostname.
$env:SERVERPOD_API_SERVER_PORT = "$Port"
$env:SERVERPOD_API_SERVER_PUBLIC_HOST = if ($PublicHost) { $PublicHost } else { 'localhost' }
$env:SERVERPOD_API_SERVER_PUBLIC_PORT = '443'
$env:SERVERPOD_API_SERVER_PUBLIC_SCHEME = 'https'

$ip = Get-NetIPAddress -AddressFamily IPv4 |
  Where-Object { $_.InterfaceAlias -notmatch 'Loopback' -and $_.IPAddress -notmatch '^(127\.|169\.)' } |
  Select-Object -First 1 -ExpandProperty IPAddress

Write-Host ""
Write-Host "EduChat server" -ForegroundColor Cyan
Write-Host "  database : $NeonUser@$NeonHost/$NeonDb"
Write-Host "  local    : http://localhost:$Port/"
if ($ip) {
  Write-Host "  same Wi-Fi: http://${ip}:$Port/   (use it with -dart-define=SERVER_URL=http://${ip}:$Port/)"
}
Write-Host "  stop     : Ctrl+C" -ForegroundColor DarkGray
Write-Host ""

Push-Location (Join-Path $PSScriptRoot 'edu_chat_server')
try {
  dart run bin/main.dart --mode production --apply-migrations --role monolith
}
finally {
  Pop-Location
}
