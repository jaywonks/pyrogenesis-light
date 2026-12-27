# Plays the same computer match without graphics on the official and the extended engine.
# The extension must not change the outcome in any way.
New-Item results -ItemType Directory -Force | Out-Null
$arguments = '-mod=public', '-autostart=random/mainland', '-autostart-nonvisual', '-autostart-seed=7', '-autostart-size=128',
	'-autostart-players=2', '-autostart-ai=1:petra', '-autostart-ai=2:petra', '-autostart-victory=endless'
foreach ($engine in 'pyrogenesis', 'pyrogenesis-light') {
	$run = Start-Process "official\binaries\system\$engine.exe" -PassThru -ArgumentList $arguments -RedirectStandardOutput "results\$engine.txt" -RedirectStandardError "results\$engine-errors.txt"
	$null = $run.Handle
	$ended = $run.WaitForExit(150000)
	if (!$ended) { $run | Stop-Process -Force; $run.WaitForExit() }
	"== $engine : ended by itself: $ended, code $($run.ExitCode)"
	Get-Content "results\$engine.txt" -Tail 6
	Get-Content "results\$engine-errors.txt" -Tail 6
	$log = Get-ChildItem $env:LOCALAPPDATA, $env:APPDATA, "$env:USERPROFILE\Documents" -Recurse -Filter mainlog.html -ErrorAction SilentlyContinue | Sort-Object LastWriteTime | Select-Object -Last 1
	if ($log) { Copy-Item $log.FullName "results\$engine-mainlog.html"; (Get-Content $log.FullName -Raw) -replace '<[^>]+>', '' -split "`n" | Where-Object { $_.Trim() } | Select-Object -Last 12 }
}
exit 0
