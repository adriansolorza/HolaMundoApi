[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.UTF8Encoding]::new($false)
Set-Location $PSScriptRoot

$diff = git diff HEAD
if (-not $diff) { "Sin cambios que revisar."; exit 0 }

$carpeta = Join-Path $PSScriptRoot "revisiones"
New-Item -ItemType Directory -Path $carpeta -Force | Out-Null
$archivo = Join-Path $carpeta ("revision-{0:yyyy-MM-dd-HHmm}.md" -f (Get-Date))

$prompt = "Revisa este diff de C#. Lista solo bugs reales, con archivo, linea y motivo."
$reporte = $diff | claude -p $prompt --permission-mode dontAsk

if ($LASTEXITCODE -ne 0) { "Claude fallo: $reporte"; exit 1 }

$reporte | Out-File $archivo -Encoding utf8
"Reporte guardado en $archivo"