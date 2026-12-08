# net_check.ps1 - Checks Windows IPv4, Default Gateway, Internet, and DNS

Write-Host "=========================================="
Write-Host "   WINDOWS NETWORK CHECK - $(Get-Date)"
Write-Host "=========================================="

# 1. Local IPv4 Address & Default Gateway
$netConfig = Get-NetIPConfiguration | Where-Object { $_.IPv4DefaultGateway -ne $null } | Select-Object -First 1
$ipAddr = $netConfig.IPv4Address.IPAddress
$gateway = $netConfig.IPv4DefaultGateway.NextHop

Write-Host "`n[1] Interface: $($netConfig.InterfaceAlias)"
Write-Host "    Local IPv4: $ipAddr"
Write-Host "    Gateway:    $gateway"

# 2. Gateway Ping Test
Write-Host "`n[2] Testing Default Gateway ($gateway)..."
if ($gateway -and (Test-Connection -ComputerName $gateway -Count 2 -Quiet)) {
    Write-Host "OK: Gateway is reachable."
} else {
    Write-Host "FAIL: Cannot reach default gateway." -ForegroundColor Red
}

# 3. External IP Ping Test (8.8.8.8)
Write-Host "`n[3] Testing External Connectivity (8.8.8.8)..."
if (Test-Connection -ComputerName "8.8.8.8" -Count 2 -Quiet) {
    Write-Host "OK: External network routing works."
} else {
    Write-Host "FAIL: No external ping response." -ForegroundColor Red
}

# 4. DNS Resolution Test
Write-Host "`n[4] Testing DNS Resolution (google.com)..."
try {
    $dnsResult = Resolve-DnsName -Name "google.com" -ErrorAction Stop | Select-Object -First 1
    Write-Host "OK: Resolved google.com -> $($dnsResult.IPAddress)"
}
catch {
    Write-Host "FAIL: DNS lookup failed." -ForegroundColor Red
}

Write-Host "=========================================="