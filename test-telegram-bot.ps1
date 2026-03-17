# Test Telegram Bot with OpenClaw

$botToken = "7790050701:AAFQaOBC90cVN_8TWeawGOzSLN8_qPHeHRU"
$chatId = "6742311838"

Write-Host "=== Testing Telegram Bot ===" -ForegroundColor Cyan

# Send test message
$text = "Xin chao! Ban dang dung model nao?"
$uri = "https://api.telegram.org/bot$botToken/sendMessage"
$body = @{
    chat_id = $chatId
    text = $text
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri $uri -Method Post -Body $body -ContentType "application/json"
    Write-Host "Message sent! ID: $($response.result.message_id)" -ForegroundColor Green
} catch {
    Write-Host "Failed: $_" -ForegroundColor Red
}

Start-Sleep -Seconds 5

# Check responses
$updatesUri = "https://api.telegram.org/bot$botToken/getUpdates?offset=-3"
$updates = Invoke-RestMethod -Uri $updatesUri -Method Get

Write-Host "`nRecent messages:" -ForegroundColor Yellow
foreach ($update in $updates.result | Select-Object -Last 3) {
    if ($update.message) {
        $msg = $update.message
        $from = if ($msg.from.is_bot) { "BOT" } else { "USER" }
        Write-Host "  [$from] $($msg.text)" -ForegroundColor Gray
    }
}

Write-Host "`nTest complete!" -ForegroundColor Green
