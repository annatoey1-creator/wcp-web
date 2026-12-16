# สร้างรูปแชร์หน้าแรก public/images/og/home.jpg (1200x630) จาก tools/og-home.html
# วิธีใช้ (จากโฟลเดอร์โปรเจกต์):  powershell -ExecutionPolicy Bypass -File tools\make-og.ps1
Add-Type -AssemblyName System.Drawing
$root = Resolve-Path (Join-Path $PSScriptRoot '..')
$html = Join-Path $root 'tools\og-home.html'
$png  = Join-Path $env:TEMP 'wcp-og-home.png'
$out  = Join-Path $root 'public\images\og\home.jpg'
$chrome = 'C:\Program Files\Google\Chrome\Application\chrome.exe'

& $chrome --headless --disable-gpu --hide-scrollbars --allow-file-access-from-files `
  --virtual-time-budget=5000 --window-size=1200,630 "--screenshot=$png" "file:///$html" 2>$null | Out-Null

$img = [System.Drawing.Image]::FromFile($png)
if ($img.Width -ne 1200 -or $img.Height -ne 630) { throw "ขนาดรูปผิด: $($img.Width)x$($img.Height)" }
New-Item -ItemType Directory -Force (Split-Path $out) | Out-Null
$codec = [System.Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() | Where-Object { $_.MimeType -eq 'image/jpeg' }
$params = New-Object System.Drawing.Imaging.EncoderParameters 1
$params.Param[0] = New-Object System.Drawing.Imaging.EncoderParameter ([System.Drawing.Imaging.Encoder]::Quality), 88L
$img.Save($out, $codec, $params)
$img.Dispose()
Remove-Item $png
Write-Output "สร้างแล้ว: $out"
