$body = @{
    login = "admin"
    password = "admin"
} | ConvertTo-Json

Invoke-RestMethod -Uri 'http://localhost:3001/api/auth/login' -Method POST -ContentType 'application/json' -Body $body
