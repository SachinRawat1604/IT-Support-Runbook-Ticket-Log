# daily_backup.ps1 - Compresses important files into a dated ZIP archive

$SourceDir = "$env:USERPROFILE\Documents\IT_Ops_Docs"
$BackupDir = "$env:USERPROFILE\Documents\IT_Backups"
$LogFile = "$BackupDir\backup.log"
$Timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$ZipPath = "$BackupDir\backup_${Timestamp}.zip"

# Create sample source and backup folders if missing
if (-not (Test-Path $SourceDir)) {
    New-Item -ItemType Directory -Path $SourceDir -Force | Out-Null
    "Sample operational checklist created on $(Get-Date)" | Out-File "$SourceDir\checklist.txt"
}
if (-not (Test-Path $BackupDir)) {
    New-Item -ItemType Directory -Path $BackupDir -Force | Out-Null
}

try {
    Compress-Archive -Path "$SourceDir\*" -DestinationPath $ZipPath -Force
    $msg = "[$(Get-Date)] SUCCESS: Created $ZipPath"
    Write-Host $msg
    Add-Content -Path $LogFile -Value $msg
}
catch {
    $errMsg = "[$(Get-Date)] ERROR: Backup failed - $($_.Exception.Message)"
    Write-Host $errMsg -ForegroundColor Red
    Add-Content -Path $LogFile -Value $errMsg
}