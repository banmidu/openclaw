$botToken = "7790050701:AAFQaOBC90cVN_8TWeawGOzSLN8_qPHeHRU"

Write-Host "=== Getting Telegram Bot Updates ===" -ForegroundColor Cyan

$uri = "https://api.telegram.org/bot$botToken/getUpdates"

try {
    $updates = Invoke-RestMethod -Uri $uri -Method Get
    
    if ($updates.result.Count -gt 0) {
        Write-Host "`nFound $($updates.result.Count) updates" -ForegroundColor Green
        
        foreach ($update in $updates.result | Select-Object -Last 10) {
            if ($update.message) {
                $msg = $update.message
                $chatId = $msg.chat.id
                $from = $msg.from
                $text = if ($msg.text) { $msg.text.Substring(0, [Math]::Min(100, $msg.text.Length)) } else { "[media]" }
                $isBot = if ($from.is_bot) { "BOT" } else { "USER" }
                
                Write-Host "`n  Update ID: $($update.update_id)" -ForegroundColor Yellow
                Write-Host "  Chat ID: $chatId" -ForegroundColor Cyan
                Write-Host "  From: $($from.first_name) ($isBot)" -ForegroundColor Gray
                Write-Host "  Text: $text" -ForegroundColor White
            }
        }
    } else {
        Write-Host "No updates found. Send a message to the bot first!" -ForegroundColor Yellow
    }
} catch {
    Write-Host "Failed: $_" -ForegroundColor Red
}
