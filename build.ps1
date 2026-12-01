# Baut aus blockade.html die Webseite für GitHub Pages (docs/index.html).
# Aufruf im Projektordner:  ./build.ps1
$root = $PSScriptRoot
$src  = Get-Content -Raw -Encoding UTF8 (Join-Path $root 'blockade.html')
$head = @'
<!doctype html>
<html lang="de">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">
<style>:root{padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}body{margin:0}[hidden]{display:none!important}*,*::before,*::after{box-sizing:border-box}</style>
<script src="config.js"></script>
</head>
<body>
'@
$out = $head + $src + "`n</body>`n</html>`n"
New-Item -ItemType Directory -Force (Join-Path $root 'docs') | Out-Null
[IO.File]::WriteAllText((Join-Path $root 'docs/index.html'), $out, [Text.UTF8Encoding]::new($false))
Write-Host 'docs/index.html gebaut.'
