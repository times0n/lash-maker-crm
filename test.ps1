$request = @{
    login = "admin"
    password = "admin"
} | ConvertTo-Json -Compress

Write-Host "Request: $request"
try {
    $response = Invoke-RestMethod -Uri "http://localhost:3001/api/auth/login" -Method POST -ContentType "application/json" -Body $request
    Write-Host "SUCCESS!" -ForegroundColor Green
    $response | ConvertTo-Json
} catch {
    Write-Host "ERROR: $_" -ForegroundColor Red
}
