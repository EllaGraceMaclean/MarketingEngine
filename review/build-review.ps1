# Builds review.html inside a pack folder: every post as it will look,
# with its images, caption (with a copy button), status and what it is waiting on.
# Usage: powershell -File review\build-review.ps1 -Pack instagram\launch-pack
# The pack folder needs a "posts" folder of .md files. Images are found in "design"
# by name: design\<post-file-name>-1.png, -2.png and so on.
param(
  [Parameter(Mandatory = $true)][string]$Pack,
  [string]$Title = ""
)
$ErrorActionPreference = "Stop"
$packPath = (Resolve-Path $Pack).Path
$postsDir = Join-Path $packPath "posts"
if (-not (Test-Path $postsDir)) { $postsDir = $packPath }
$designDir = Join-Path $packPath "design"
if ($Title -eq "") { $Title = (Split-Path $packPath -Leaf) -replace "-", " " }

function Esc([string]$s) {
  if ($null -eq $s) { return "" }
  return $s.Replace("&", "&amp;").Replace("<", "&lt;").Replace(">", "&gt;").Replace('"', "&quot;")
}
function Paras([string]$s) {
  if ([string]::IsNullOrWhiteSpace($s)) { return "" }
  $out = ""
  foreach ($p in ($s.Trim() -split "(\r?\n){2,}")) {
    if (-not [string]::IsNullOrWhiteSpace($p)) { $out += "<p>" + ((Esc $p.Trim()) -replace "\r?\n", "<br>") + "</p>" }
  }
  return $out
}

$cards = ""
$counts = @{}
$n = 0
foreach ($file in (Get-ChildItem $postsDir -Filter *.md | Where-Object { $_.Name -notmatch "^(_|README|stories)" } | Sort-Object Name)) {
  $text = [System.IO.File]::ReadAllText($file.FullName, [System.Text.Encoding]::UTF8)
  $meta = @{}
  $body = $text
  if ($text -match "(?s)^---\r?\n(.*?)\r?\n---\r?\n(.*)$") {
    $body = $Matches[2]
    foreach ($line in ($Matches[1] -split "\r?\n")) {
      if ($line -match "^([a-z_]+):\s*(.*)$") { $meta[$Matches[1]] = $Matches[2].Trim() }
    }
  }
  $heading = ""
  if ($body -match "(?m)^# (.+)$") { $heading = $Matches[1].Trim() }
  $sections = @{}
  foreach ($m in [regex]::Matches($body, "(?ms)^## (.+?)\r?\n(.*?)(?=^## |\z)")) {
    $sections[$m.Groups[1].Value.Trim()] = $m.Groups[2].Value.Trim()
  }
  $n++
  $base = $file.BaseName
  $status = if ($meta["status"]) { $meta["status"] } else { "drafted" }
  $counts[$status] = 1 + [int]$counts[$status]
  $topic = if ($meta["topic"]) { $meta["topic"] } else { $heading }

  # Images
  $imgs = @()
  if (Test-Path $designDir) {
    $imgs = @(Get-ChildItem $designDir -Filter "$base-*.png" | Sort-Object { [int]($_.BaseName -replace "^.*-", "") })
  }
  $media = ""
  if ($imgs.Count -gt 0) {
    foreach ($i in $imgs) { $media += "<a href=""design/$($i.Name)"" target=""_blank""><img loading=""lazy"" src=""design/$($i.Name)"" alt=""""></a>" }
  } else {
    $line = $sections["The line across the top"]
    if (-not $line) { $line = $sections["Cover text"] }
    $what = if ($meta["format"] -eq "reel") { "Reel, to be filmed" } else { "Waiting for a photo" }
    $media = "<div class=""ph""><span>$what</span><strong>" + (Esc $line) + "</strong></div>"
  }

  # Caption exactly as it would be pasted into Instagram
  $parts = @()
  foreach ($k in @("Caption", "General information line", "Closing line")) {
    $v = $sections[$k]
    if ($v -and -not ($parts -join "`n").Contains($v)) { $parts += $v }
  }
  if ($sections["Hashtags"]) { $parts += $sections["Hashtags"] }
  $caption = ($parts -join "`n`n") -replace "\r", ""

  # What it is waiting on
  $waits = @()
  if ($meta["clinical_content"] -match "not confirmed") { $waits += "Your confirmation of the clinical content" }
  if ($imgs.Count -eq 0 -and $meta["format"] -eq "reel") { $waits += "Filming" }
  elseif ($imgs.Count -eq 0) { $waits += "A photo from you" }
  if ($status -notin @("approved", "scheduled", "published")) { $waits += "Your approval" }
  $waitHtml = ""
  if ($waits.Count -gt 0) { $waitHtml = "<div class=""wait""><b>Waiting on:</b> " + (Esc ($waits -join "; ")) + "</div>" }

  $extra = ""
  foreach ($k in @("Script", "Text on screen", "Shot list", "The photo")) {
    if ($sections[$k]) { $extra += "<details><summary>" + (Esc $k) + "</summary><pre>" + (Esc $sections[$k]) + "</pre></details>" }
  }
  $checks = ""
  if ($meta["checks"]) { $checks = "<div class=""checks""><b>Checks:</b> " + (Esc $meta["checks"]) + "</div>" }
  $count = if ($imgs.Count -gt 1) { "$($imgs.Count) slides" } elseif ($imgs.Count -eq 1) { "1 image" } else { "no image yet" }

  $cards += @"
<article class="card" data-status="$(Esc $status)">
  <header>
    <span class="num">$('{0:d2}' -f $n)</span>
    <div class="ttl"><h2>$(Esc $topic)</h2><div class="sub">$(Esc $heading) &middot; $count &middot; <code>$(Esc $file.Name)</code></div></div>
    <span class="chip s-$(Esc $status)">$(Esc $status)</span>
  </header>
  <div class="media">$media</div>
  <div class="cols">
    <div class="cap">
      <div class="caphead"><h3>Caption</h3><button type="button" class="copy">Copy caption</button></div>
      <div class="captext">$(Paras $caption)</div>
      <textarea class="raw" readonly>$(Esc $caption)</textarea>
    </div>
    <div class="side">$waitHtml$checks$extra</div>
  </div>
</article>
"@
}

$summary = ""
foreach ($k in @("drafted", "checked", "approved", "scheduled", "published")) {
  if ($counts[$k]) { $summary += "<button type=""button"" class=""chip s-$k filter"" data-f=""$k"">$($counts[$k]) $k</button>" }
}
$built = Get-Date -Format "d MMMM yyyy, h:mm tt"

$html = @"
<!doctype html>
<html lang="en-AU"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Review: $(Esc $Title)</title>
<link rel="preconnect" href="https://fonts.googleapis.com"><link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Instrument+Sans:wght@400;500;600&family=Newsreader:opsz,wght@6..72,400;6..72,500&display=swap" rel="stylesheet">
<style>
:root{--terra:#C0392B;--brown:#3A1A12;--ink:#352F2D;--blush:#FFF6F4;--blush2:#F0E3DF;--line:#E2CDC7}
*{box-sizing:border-box}
body{margin:0;background:var(--blush2);color:var(--ink);font-family:"Instrument Sans",system-ui,sans-serif;line-height:1.5}
.top{background:var(--blush);border-bottom:1px solid var(--line);padding:28px 24px;position:sticky;top:0;z-index:5}
.wrap{max-width:1100px;margin:0 auto}
.top h1{margin:0;font-weight:500;font-size:26px;color:var(--terra);text-transform:capitalize}
.top p{margin:4px 0 12px;font-size:14px;color:#7a6a65}
.chips{display:flex;gap:8px;flex-wrap:wrap}
.chip{border:0;border-radius:999px;padding:4px 12px;font:600 12px "Instrument Sans",sans-serif;letter-spacing:.04em;text-transform:uppercase;background:var(--line);color:var(--brown);white-space:nowrap}
button.chip{cursor:pointer}button.chip.on{outline:2px solid var(--brown)}
.s-checked{background:#F3D3D0;color:#8E2A1F}.s-approved,.s-scheduled,.s-published{background:var(--terra);color:#fff}
main{padding:24px}
.card{background:#fff;border-radius:14px;margin:0 auto 24px;max-width:1100px;padding:22px;border:1px solid var(--line)}
.card header{display:flex;gap:14px;align-items:center;margin-bottom:16px}
.num{font:500 28px "Newsreader",serif;color:var(--terra);min-width:36px}
.ttl{flex:1;min-width:0}.ttl h2{margin:0;font-size:19px;font-weight:600}
.sub{font-size:13px;color:#7a6a65}.sub code{font-size:12px}
.media{display:flex;gap:10px;overflow-x:auto;padding-bottom:10px;margin-bottom:16px}
.media img{height:330px;width:auto;border-radius:6px;display:block;border:1px solid var(--line)}
.ph{height:330px;aspect-ratio:4/5;border:2px dashed var(--line);border-radius:6px;background:var(--blush);display:flex;flex-direction:column;justify-content:center;gap:10px;padding:22px}
.ph span{font-size:12px;text-transform:uppercase;letter-spacing:.08em;color:var(--terra);font-weight:600}
.ph strong{font:500 20px/1.25 "Instrument Sans",sans-serif;color:var(--terra)}
.cols{display:grid;grid-template-columns:minmax(0,3fr) minmax(0,2fr);gap:24px}
@media(max-width:760px){.cols{grid-template-columns:1fr}.media img,.ph{height:260px}.top{position:static}}
.caphead{display:flex;justify-content:space-between;align-items:center;margin-bottom:6px}
h3{margin:0;font-size:12px;letter-spacing:.08em;text-transform:uppercase;color:var(--terra)}
.captext{font:400 17px/1.55 "Newsreader",serif}.captext p{margin:0 0 12px}
.copy{background:var(--terra);color:#fff;border:0;border-radius:8px;padding:8px 14px;font:600 13px "Instrument Sans",sans-serif;cursor:pointer}
.copy.done{background:var(--brown)}
.raw{position:absolute;left:-9999px;top:0;height:1px;width:1px;opacity:0}
.side{font-size:14px}.wait,.checks{background:var(--blush);border-radius:8px;padding:10px 12px;margin-bottom:10px}
.wait{border-left:3px solid var(--terra)}
details{margin-bottom:8px}summary{cursor:pointer;font-weight:600}
pre{white-space:pre-wrap;font:14px/1.5 "Instrument Sans",sans-serif;margin:8px 0 0}
.card.hide{display:none}
</style></head><body>
<div class="top"><div class="wrap">
  <h1>$(Esc $Title)</h1>
  <p>$n posts &middot; built $built &middot; to change or approve a post, tell Claude its number. Click a status to show only those posts; click an image to open it full size.</p>
  <div class="chips">$summary</div>
</div></div>
<main>
$cards
</main>
<script>
document.querySelectorAll('.copy').forEach(function(b){b.addEventListener('click',function(){
  var t=b.closest('.cap').querySelector('.raw');
  function ok(){b.textContent='Copied';b.classList.add('done');setTimeout(function(){b.textContent='Copy caption';b.classList.remove('done')},1600)}
  function old(){t.select();document.execCommand('copy');ok()}
  if(navigator.clipboard&&window.isSecureContext){navigator.clipboard.writeText(t.value).then(ok,old)}else{old()}
})});
document.querySelectorAll('.filter').forEach(function(f){f.addEventListener('click',function(){
  var on=f.classList.contains('on');
  document.querySelectorAll('.filter').forEach(function(x){x.classList.remove('on')});
  if(!on)f.classList.add('on');
  document.querySelectorAll('.card').forEach(function(c){c.classList.toggle('hide',!on&&c.dataset.status!==f.dataset.f)});
})});
</script>
</body></html>
"@
$out = Join-Path $packPath "review.html"
[System.IO.File]::WriteAllText($out, $html, (New-Object System.Text.UTF8Encoding($false)))
Write-Output "Built $out ($n posts)"
