# Тестовый скрипт для проверки Telegram API

Write-Host "========================================"
Write-Host "Telegram Send Message Test"
Write-Host "========================================"
Write-Host ""

# 1. Авторизация
Write-Host "Step 1: Авторизация..."
$authBody = @{
    login = "admin"
    password = "admin"
} | ConvertTo-Json -Compress

try {
    $authResponse = Invoke-RestMethod -Uri "http://localhost:3001/api/auth/login" -Method POST -ContentType "application/json" -Body $authBody
    $token = $authResponse.token
    Write-Host "Token: $token" -ForegroundColor Green
} catch {
    Write-Host "Authorization failed: $_" -ForegroundColor Red
    exit 1
}

Write-Host ""

# 2. Получение настроек
Write-Host "Step 2: Получение настроек..."
$headers = @{
    Authorization = "Bearer $token"
}

try {
    $settings = Invoke-RestMethod -Uri "http://localhost:3001/api/settings" -Method GET -Headers $headers
    Write-Host "Bot Token: $($settings.telegram_bot_token.Substring(0, 20))..." -ForegroundColor Yellow
    Write-Host "Username: $($settings.telegram_channel_id)" -ForegroundColor Yellow
    Write-Host "Message: $($settings.telegram_message_text)" -ForegroundColor Yellow
} catch {
    Write-Host "Get settings failed: $_" -ForegroundColor Red
}

Write-Host ""

# 3. Отправка сообщения
Write-Host "Step 3: Отправка сообщения..."
try {
    $response = Invoke-RestMethod -Uri "http://localhost:3001/api/telegram/send-reminders" -Method POST -Headers $headers
    Write-Host "Result: SUCCESS" -ForegroundColor Green
    Write-Host "Sent: $($response.sent)" -ForegroundColor Green
    Write-Host "Message: $($response.message)" -ForegroundColor Green
} catch {
    Write-Host "Result: FAILED" -ForegroundColor Red
    $errorBody = $_.ErrorDetails.Message | ConvertFrom-Json
    Write-Host "Error: $($errorBody.error)" -ForegroundColor Red
    if ($errorBody.details) {
        Write-Host "Details: $($errorBody.details)" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "========================================"
