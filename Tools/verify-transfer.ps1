param([string]$ProjectRoot=(Split-Path -Parent $PSScriptRoot))
$ErrorActionPreference='Stop'
$senderoManifestPath=Join-Path $ProjectRoot 'Transferencia\manifest.json'
$senderoManifest=Get-Content -LiteralPath $senderoManifestPath -Raw | ConvertFrom-Json
$senderoFailures=[System.Collections.Generic.List[string]]::new()
$senderoChecked=0
foreach($senderoEntry in $senderoManifest.files){
    $senderoFile=Join-Path $ProjectRoot $senderoEntry.path
    if(-not(Test-Path -LiteralPath $senderoFile -PathType Leaf)){$senderoFailures.Add('Falta: '+$senderoEntry.path);continue}
    if((Get-Item -LiteralPath $senderoFile).Length -ne $senderoEntry.bytes){$senderoFailures.Add('Tamaño distinto: '+$senderoEntry.path);continue}
    if((Get-FileHash -LiteralPath $senderoFile -Algorithm SHA256).Hash.ToLowerInvariant() -ne $senderoEntry.sha256){$senderoFailures.Add('Contenido distinto: '+$senderoEntry.path)}
    $senderoChecked++
}
[pscustomobject]@{checked=$senderoChecked;expected=$senderoManifest.files.Count;passed=$senderoFailures.Count -eq 0;failures=$senderoFailures.ToArray()} | ConvertTo-Json -Depth 4
if($senderoFailures.Count){exit 1}
