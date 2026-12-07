# Test-IntuneConnectivity.ps1
Function Test-IntuneConnectivity {
   $urls = @(
       "https://login.microsoftonline.com",
       "https://graph.microsoft.com",
       "https://endpoint.microsoft.com"
   )
   foreach ($url in $urls) {
       try {
           $response = Invoke-WebRequest -Uri $url -UseBasicParsing
           if ($response.StatusCode -eq 200) {
               Write-Host "Connection to $url succeeded." -ForegroundColor Green
           }
       } catch {
           Write-Host "Connection to $url failed." -ForegroundColor Red
       }
   }
}
Test-IntuneConnectivity

# This script tests connectivity to key Microsoft Intune endpoints by sending HTTP requests to the specified URLs. It checks if the response status code is 200 (OK) and outputs the result to the console. If the connection fails, it catches the exception and outputs a failure message.
# We can verify that the script is working correctly by  running it in a PowerShell environment with internet access. The expected output should indicate successful connections to the specified URLs or failure messages if any of the connections fail.
# if we pushed it from MDM to the device, it should run and return the results in the Intune console.