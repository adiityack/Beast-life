param(
  [string]$WebhookUrl = "http://localhost:5678/webhook/beastlife-support-inbound",
  [string]$CsvPath = "data/customer_queries_sample.csv",
  [int]$DelayMs = 120
)

if (-not (Test-Path $CsvPath)) {
  Write-Error "CSV file not found: $CsvPath"
  exit 1
}

$rows = Import-Csv $CsvPath
if ($rows.Count -eq 0) {
  Write-Error "CSV has no rows: $CsvPath"
  exit 1
}

$ok = 0
$fail = 0
$idx = 0

Write-Host "Sending $($rows.Count) sample queries to: $WebhookUrl"

foreach ($r in $rows) {
  $idx++
  $payload = @{
    platform = $r.platform
    sender_id = $r.sender_id
    message_text = $r.message_text
    timestamp = $r.timestamp
  } | ConvertTo-Json -Depth 5

  try {
    $resp = Invoke-RestMethod -Method Post -Uri $WebhookUrl -ContentType "application/json" -Body $payload -TimeoutSec 30
    $ok++
    Write-Host "[$idx/$($rows.Count)] OK  -> $($r.platform) | $($r.sender_id)"
  }
  catch {
    $fail++
    Write-Warning "[$idx/$($rows.Count)] FAIL -> $($r.platform) | $($r.sender_id) | $($_.Exception.Message)"
  }

  Start-Sleep -Milliseconds $DelayMs
}

Write-Host "Done. Success: $ok | Fail: $fail"
if ($fail -gt 0) { exit 2 }
