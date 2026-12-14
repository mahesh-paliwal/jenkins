@echo off

echo ==============================
echo Hello Mahesh
echo Jenkins is working successfully
echo ==============================

echo.
echo Current User:
whoami

echo.
echo Your Selected Name:
echo Hello %YourName%

echo.
echo Are You Ready?
echo %AreYouReady%

echo.
echo Printing Multiple Names:

powershell -NoProfile -Command "$env:GreetPeople -split '\r?\n' | ForEach-Object { $_.Trim() } | Where-Object { $_ } | Out-File -Encoding ascii '%TEMP%\jenkins_names.txt'"

for /f "usebackq delims=" %%A in ("%TEMP%\jenkins_names.txt") do (
    echo Hello %%A
)

del "%TEMP%\jenkins_names.txt"

echo.
echo Sleeping for 30 seconds

powershell -NoProfile -Command "Start-Sleep -Seconds 30"

echo.
echo Woke up now

echo.
echo Build Completed Successfully
