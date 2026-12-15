# Resizes the photos in source-photos\ into web-ready copies in docs\img\.
# Run from the project folder:  powershell -ExecutionPolicy Bypass -File tools\make-images.ps1
Add-Type -AssemblyName System.Drawing
$root = Split-Path $PSScriptRoot -Parent
$src  = Join-Path $root 'source-photos'
$out  = Join-Path $root 'docs\img'
New-Item -ItemType Directory -Force $out | Out-Null
$jpeg = [System.Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() | Where-Object { $_.MimeType -eq 'image/jpeg' }

function Save-Crop($inFile, $outFile, $w, $h, $quality, $cx = 0.5, $cy = 0.5, $png = $false, $zoom = 1.0) {
  $img = [System.Drawing.Image]::FromFile($inFile)
  # largest crop of the target aspect ratio (divided by zoom), centred on (cx, cy)
  $ratio = $w / $h
  if ($img.Width / $img.Height -gt $ratio) { $ch = $img.Height; $cw = [int]($ch * $ratio) } else { $cw = $img.Width; $ch = [int]($cw / $ratio) }
  $cw = [int]($cw / $zoom); $ch = [int]($ch / $zoom)
  $x = [Math]::Min([Math]::Max(0, [int]($img.Width * $cx - $cw / 2)), $img.Width - $cw)
  $y = [Math]::Min([Math]::Max(0, [int]($img.Height * $cy - $ch / 2)), $img.Height - $ch)
  $bmp = New-Object System.Drawing.Bitmap $w, $h
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.InterpolationMode = 'HighQualityBicubic'; $g.SmoothingMode = 'HighQuality'; $g.PixelOffsetMode = 'HighQuality'; $g.CompositingQuality = 'HighQuality'
  $attr = New-Object System.Drawing.Imaging.ImageAttributes
  $attr.SetWrapMode([System.Drawing.Drawing2D.WrapMode]::TileFlipXY)
  $g.DrawImage($img, (New-Object System.Drawing.Rectangle 0, 0, $w, $h), $x, $y, $cw, $ch, [System.Drawing.GraphicsUnit]::Pixel, $attr)
  if ($png) { $bmp.Save($outFile, [System.Drawing.Imaging.ImageFormat]::Png) }
  else {
    $p = New-Object System.Drawing.Imaging.EncoderParameters 1
    $p.Param[0] = New-Object System.Drawing.Imaging.EncoderParameter ([System.Drawing.Imaging.Encoder]::Quality), ([long]$quality)
    $bmp.Save($outFile, $jpeg, $p)
  }
  $g.Dispose(); $bmp.Dispose(); $img.Dispose()
}

# story photos: 3:4 portrait, 900 x 1200
foreach ($n in 'loaves','cheese','cocoa','classic','golden','ham-cheese','choc-chip','wheat') {
  Save-Crop (Join-Path $src "$n.jpg") (Join-Path $out "$n.jpg") 900 1200 78
}
# logo: square, plus a small PNG for the browser tab and home-screen icon
# (cropped in on the plush baker's face so it still reads at small sizes)
Save-Crop (Join-Path $src 'doughton-logo.jpg') (Join-Path $out 'logo.jpg') 480 480 84 0.44 0.44 $false 1.45
Save-Crop (Join-Path $src 'doughton-logo.jpg') (Join-Path $out 'icon-180.png') 180 180 0 0.44 0.44 $true 1.45
# link preview for WhatsApp / Instagram / Telegram: 1200 x 630 from the five-loaves photo
Save-Crop (Join-Path $src 'loaves.jpg') (Join-Path $out 'share-preview.jpg') 1200 630 82 0.5 0.5
Get-ChildItem $out | ForEach-Object { '{0,-20} {1,6} KB' -f $_.Name, [int]($_.Length / 1KB) }
