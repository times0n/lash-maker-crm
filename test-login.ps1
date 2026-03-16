$body = @{
    login = "admin"
    password = "admin"
} | ConvertTo-Json

Write-Host "Sending request to http://localhost:3001/api/auth/login..."
Write-Host "Body: $body"

try {
    $response = Invoke-RestMethod -Uri "http://localhost:3001/api/auth/login" -Method POST -ContentType "application/json" -Body $body
    Write-Host "Success!"
    Write-Host "Response: $($response | ConvertTo-Json)"
} catch {
    Write-Host "Error: $_"
    Write-Host "Status Code: $($_.Exception.Response.StatusCode)"
    $reader = New-Object System.IO.StreamReader($_.Exception.Response.GetResponseStream())
    $reader.ReadToEnd()
}
