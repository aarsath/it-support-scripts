<#
.SYNOPSIS
    Step-by-step network checks for a "no internet" ticket. Read-only.
.DESCRIPTION
    Learning/practice example. Works outwards: adapter -> IP address ->
    default gateway -> DNS -> a public website. The first step that
    fails usually points at the cause.
.EXAMPLE
    .\Test-NetworkConnectivity.ps1
#>

function Test-Step {
    param([string]$Name, [scriptblock]$Check)
    try {
        $result = & $Check
        if ($result) { Write-Host "[PASS] $Name" -ForegroundColor Green }
        else { Write-Host "[FAIL] $Name" -ForegroundColor Red }
        return [bool]$result
    } catch {
        Write-Host "[FAIL] $Name - $($_.Exception.Message)" -ForegroundColor Red
        return $false
    }
}

$config = Get-NetIPConfiguration | Where-Object { $_.IPv4Address } | Select-Object -First 1

if (-not $config) {
    Write-Host "No adapter with an IPv4 address was found. Check Wi-Fi/cable and adapter state." -ForegroundColor Red
    Get-NetAdapter | Format-Table Name, Status, LinkSpeed -AutoSize
    return
}

"Adapter : $($config.InterfaceAlias)"
"IPv4    : $($config.IPv4Address.IPAddress)"
"Gateway : $($config.IPv4DefaultGateway.NextHop)"
"DNS     : $($config.DNSServer.ServerAddresses -join ', ')"

if ($config.IPv4Address.IPAddress -like '169.254.*') {
    Write-Host "169.254.x.x means DHCP failed - the PC did not get an address from the router/server." -ForegroundColor Yellow
}

Test-Step 'Ping default gateway' { Test-Connection $config.IPv4DefaultGateway.NextHop -Count 2 -Quiet } | Out-Null
Test-Step 'Ping public IP (1.1.1.1)' { Test-Connection 1.1.1.1 -Count 2 -Quiet } | Out-Null
Test-Step 'Resolve DNS name' { [bool](Resolve-DnsName www.microsoft.com -ErrorAction Stop) } | Out-Null
Test-Step 'HTTPS request' { (Invoke-WebRequest https://www.microsoft.com -UseBasicParsing -TimeoutSec 10).StatusCode -eq 200 } | Out-Null

Write-Host "`nHow to read this: gateway fail = local network; IP pass + DNS fail = DNS problem; all pass = check the app/browser/proxy."
