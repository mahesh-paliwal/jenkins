
Write-Host "================================"
Write-Host "Hello Mahesh"
Write-Host "Jenkins is working successfully"
Write-Host "================================"

Write-Host ""
Write-Host "Current User:"
whoami

Write-Host ""
Write-Host "Your Selected Name:"
Write-Host "Hello $env:YourName"

Write-Host ""
Write-Host "Are You Ready?"
Write-Host $env:AreYouReady

Write-Host ""
Write-Host "Printing Multiple Names:"

$names = $env:GreetPeople -split '\r?\n'

foreach ($name in $names) {
    if ($name.Trim()) {
        Write-Host "Hello $($name.Trim())"
    }
}

Write-Host ""
Write-Host "Sleeping for 30 seconds"

Start-Sleep -Seconds 30

Write-Host ""
Write-Host "Woke up now"

Write-Host ""
Write-Host "Build Completed Successfully"
