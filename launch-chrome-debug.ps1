# Find Chrome executable
$chromePath = @(
    "${env:ProgramFiles}\Google\Chrome\Application\chrome.exe",
    "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe",
    "${env:LOCALAPPDATA}\Google\Chrome\Application\chrome.exe"
) | Where-Object { Test-Path $_ } | Select-Object -First 1

if (-not $chromePath) {
    Write-Host "ERROR: Chrome not found!" -ForegroundColor Red
    exit 1
}

# Launch Chrome with remote debugging
Start-Process $chromePath -ArgumentList @(
    "--remote-debugging-address=0.0.0.0",
    "--remote-debugging-port=9222",
    "--user-data-dir=$env:TEMP\openclaw-chrome-profile",
    "--no-first-run",
    "--no-default-browser-check",
    "--disable-features=HostHeaderValidation"
)

Start-Sleep -Seconds 2

# Verify port is listening
$listening = netstat -an | Select-String ":9222.*LISTENING"
if ($listening) {
    Write-Host "✓ Chrome launched successfully with remote debugging on port 9222" -ForegroundColor Green
    Write-Host "✓ Gateway can now control this Chrome instance!" -ForegroundColor Green
} else {
    Write-Host "⚠ Chrome started but port 9222 may not be listening" -ForegroundColor Yellow
}
