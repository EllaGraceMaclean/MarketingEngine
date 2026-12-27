# Exports every slide in a slide-kit HTML file as a 1080 by 1350 PNG beside it.
# Usage:  powershell -File design\export-slides.ps1 -Html instagram\posts\2027-01-11\design\carousel.html
# Output: slide-1.png, slide-2.png ... (or <Prefix>-1.png) in the same folder as the HTML file.

param(
  [Parameter(Mandatory = $true)][string]$Html,
  [string]$Prefix = "slide",
  [int]$Width = 1080,
  [int]$Height = 1350
)

$ErrorActionPreference = "Stop"

$browser = @(
  "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe",
  "C:\Program Files\Microsoft\Edge\Application\msedge.exe",
  "C:\Program Files\Google\Chrome\Application\chrome.exe",
  "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe"
) | Where-Object { Test-Path $_ } | Select-Object -First 1

if (-not $browser) { throw "Neither Microsoft Edge nor Google Chrome was found." }

$full = (Resolve-Path $Html).Path
$dir = Split-Path $full -Parent
$url = "file:///" + (($full -replace '\\', '/') -replace ' ', '%20')
$profileDir = Join-Path $env:TEMP "slide-kit-browser-profile"

$numbers = [regex]::Matches((Get-Content -Raw -Encoding UTF8 $full), 'data-n="(\d+)"') |
  ForEach-Object { [int]$_.Groups[1].Value } | Sort-Object -Unique

if (-not $numbers) { throw "No slides found. Each slide needs a data-n number." }

foreach ($n in $numbers) {
  $out = Join-Path $dir "$Prefix-$n.png"
  if (Test-Path $out) { Remove-Item $out }
  $arguments = @(
    "--headless=new", "--disable-gpu", "--hide-scrollbars",
    "--user-data-dir=`"$profileDir`"",
    "--window-size=$Width,$Height",
    "--virtual-time-budget=9000",
    "--screenshot=`"$out`"",
    "`"$url`?s=$n`""
  )
  Start-Process -FilePath $browser -ArgumentList $arguments -Wait -WindowStyle Hidden
  if (Test-Path $out) { Write-Output "exported $Prefix-$n.png" } else { Write-Output "FAILED  $Prefix-$n.png" }
}
