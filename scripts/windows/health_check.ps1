# health_check.ps1 - Checks CPU, RAM, C: drive space, and key Windows services

Write-Host "=========================================="
Write-Host "   WINDOWS HEALTH CHECK - $(Get-Date)"
Write-Host "=========================================="

# 1. CPU Load
$cpu = (Get-CimInstance Win32_Processor | Measure-Object -Property LoadPercentage -Average).Average
Write-Host "`n[1] Average CPU Load: ${cpu}%"

# 2. Memory (RAM) Usage
$os = Get-CimInstance Win32_OperatingSystem
$freeRamMB = [math]::Round($os.FreePhysicalMemory / 1024, 0)
$totalRamMB = [math]::Round($os.TotalVisibleMemorySize / 1024, 0)
Write-Host "[2] Free RAM: ${freeRamMB} MB / ${totalRamMB} MB total"

# 3. Disk Space Check on C: (Alert if > 80% used)
$disk = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"
$usedGB = [math]::Round(($disk.Size - $disk.FreeSpace) / 1GB, 1)
$totalGB = [math]::Round($disk.Size / 1GB, 1)
$usedPct = [math]::Round((($disk.Size - $disk.FreeSpace) / $disk.Size) * 100, 0)

Write-Host "[3] C: Drive Usage: ${usedGB} GB / ${totalGB} GB (${usedPct}% used)"
if ($usedPct -gt 80) {
    Write-Host "WARNING: C: drive usage is above 80%!" -ForegroundColor Yellow
} else {
    Write-Host "OK: Disk usage is within normal limits."
}

# 4. Print Spooler Service Check
$spooler = Get-Service -Name "Spooler" -ErrorAction SilentlyContinue
Write-Host "`n[4] Print Spooler Service Status: $($spooler.Status)"

Write-Host "=========================================="