
# Automated load test for Java Task Tracker

$url = "http://localhost:8081/tasks"
$totalRequests = 300
$successful = 0
$failed = 0
$responseTimes = @()

Write-Host "Starting automated load test..."
Write-Host "Target: $url"

for ($i = 1; $i -le $totalRequests; $i++) {
    try {
        $timer = [System.Diagnostics.Stopwatch]::StartNew()

        $response = Invoke-WebRequest -Uri $url -UseBasicParsing -TimeoutSec 10

        $timer.Stop()

        if ($response.StatusCode -eq 200) {
            $successful++
            $responseTimes += $timer.Elapsed.TotalMilliseconds
        } else {
            $failed++
        }
    }
    catch {
        $failed++
        Write-Host "Request $i failed: $_"
    }
}

$averageTime = ($responseTimes | Measure-Object -Average).Average
$maxTime = ($responseTimes | Measure-Object -Maximum).Maximum

Write-Host ""
Write-Host "=== Load Test Results ==="
Write-Host "Total requests: $totalRequests"
Write-Host "Successful requests: $successful"
Write-Host "Failed requests: $failed"
Write-Host ("Average response time: {0:N2} ms" -f $averageTime)
Write-Host ("Maximum response time: {0:N2} ms" -f $maxTime)

if ($failed -gt 0) {
    Write-Host "LOAD TEST FAILED"
    exit 1
}

Write-Host "LOAD TEST PASSED"
exit 0
