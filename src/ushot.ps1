param([string]$Url,[string]$Out,[int]$W=1440,[int]$H=900)
$e="C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
$png=[IO.Path]::ChangeExtension($Out,".png")
Start-Process -FilePath $e -ArgumentList "--headless=new","--disable-gpu","--hide-scrollbars","--user-data-dir=$env:TEMP\edgeprev","--allow-file-access-from-files","--virtual-time-budget=4000","--window-size=$W,$H","--screenshot=$png",$Url -Wait -NoNewWindow 2>$null
Add-Type -AssemblyName System.Drawing; $i=[Drawing.Image]::FromFile($png); $i.Save($Out,[Drawing.Imaging.ImageFormat]::Jpeg); $i.Dispose(); Remove-Item $png; "ok $Out"
