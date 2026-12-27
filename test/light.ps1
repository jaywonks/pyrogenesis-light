# Opens a small match with a software renderer, changes the light through the new function and takes pictures.
gh release download -R pal1000/mesa-dist-win -p '*release-msvc.7z' -O mesa.7z
7z x mesa.7z -omesa -y | Out-Null
Copy-Item mesa\x64\opengl32.dll, mesa\x64\libgallium_wgl.dll, mesa\x64\dxil.dll official\binaries\system -ErrorAction SilentlyContinue
Copy-Item extension\test\lighttest official\binaries\data\mods\lighttest -Recurse
$env:GALLIUM_DRIVER = 'llvmpipe'
$run = Start-Process official\binaries\system\pyrogenesis-light.exe -PassThru -ArgumentList '-mod=public', '-mod=lighttest', '-nosound', '-conf=windowed:true', '-conf=xres:1024', '-conf=yres:700',
	'-autostart=random/mainland', '-autostart-seed=7', '-autostart-size=128', '-autostart-players=2', '-autostart-victory=endless'
$null = $run.Handle
Add-Type -AssemblyName System.Windows.Forms, System.Drawing
for ($i = 1; $i -le 16; ++$i) {
	Start-Sleep 12
	$area = [Windows.Forms.Screen]::PrimaryScreen.Bounds
	$picture = New-Object Drawing.Bitmap $area.Width, $area.Height
	[Drawing.Graphics]::FromImage($picture).CopyFromScreen(0, 0, 0, 0, $picture.Size)
	$picture.Save("$pwd\results\screen-{0:00}.png" -f $i)
	if ($run.HasExited) { break }
}
$alive = !$run.HasExited
if ($alive) { $run | Stop-Process -Force }
$log = Get-ChildItem $env:LOCALAPPDATA, $env:APPDATA, "$env:USERPROFILE\Documents" -Recurse -Filter mainlog.html -ErrorAction SilentlyContinue | Sort-Object LastWriteTime | Select-Object -Last 1
Copy-Item $log.FullName results\light-mainlog.html
$text = (Get-Content $log.FullName -Raw) -replace '<[^>]+>', ''
$text -split "`n" | Where-Object { $_ -cmatch 'LIGHTTEST|ERROR: ' } | Select-Object -First 25
if (!$alive) { throw "The engine ended early with code $($run.ExitCode)." }
if ($text -cmatch 'ERROR: ') { throw 'The engine reported errors.' }
if ($text -notmatch 'LIGHTTEST night') { throw 'The light was never changed.' }
