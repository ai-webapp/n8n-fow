# Verifica accesso API n8n
$baseUrl = "https://primary-production-ab119.up.railway.app"
$apiKey = $env:N8N_API_KEY
if (-not $apiKey) {
    $apiKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiI4ZTRkMGU4Ni0zNDVmLTRhM2ItOTg0OC1kZWNiMWNiN2ZhODQiLCJpc3MiOiJuOG4iLCJhdWQiOiJwdWJsaWMtYXBpIiwiaWF0IjoxNzY5ODY3OTg1fQ.KVgVUd9eFii21qR73njoaX9s7SWxkdNze_ptPoJSyE8"
}
$headers = @{
    "accept" = "application/json"
    "X-N8N-API-KEY" = $apiKey
}
try {
    $r = Invoke-WebRequest -Uri "$baseUrl/api/v1/workflows?limit=1" -Headers $headers -UseBasicParsing
    Write-Output "OK: API access verified (HTTP $($r.StatusCode))"
    exit 0
} catch {
    $code = $_.Exception.Response.StatusCode.value__
    $msg = $_.Exception.Message
    if ($_.Exception.Response) {
        try {
            $reader = New-Object System.IO.StreamReader($_.Exception.Response.GetResponseStream())
            $reader.BaseStream.Position = 0
            $body = $reader.ReadToEnd()
            Write-Output "ERR: HTTP $code - $msg - $body"
        } catch { Write-Output "ERR: HTTP $code - $msg" }
    } else {
        Write-Output "ERR: $msg"
    }
    exit 1
}
