$ErrorActionPreference = 'Stop'
Write-Host '=== TERRALOKA WEBGIS · FIRELENS EDITION ===' -ForegroundColor Cyan

$null = & docker info 2>$null
if ($LASTEXITCODE -ne 0) {
    Write-Host 'Docker Desktop belum berjalan. Buka Docker Desktop, tunggu Engine aktif, lalu jalankan ulang script ini.' -ForegroundColor Red
    exit 1
}

if (-not (Test-Path '.env')) {
    Copy-Item '.env.example' '.env'
    Write-Host 'File .env dibuat dari .env.example.' -ForegroundColor Green
}

& docker compose up --build -d
if ($LASTEXITCODE -ne 0) {
    Write-Host 'Container belum berhasil dijalankan. Periksa pesan Docker di atas.' -ForegroundColor Red
    exit $LASTEXITCODE
}

Write-Host 'Menunggu backend dan frontend siap (impor awal data dapat memerlukan beberapa menit)...' -ForegroundColor Yellow
$ready = $false
for ($i = 0; $i -lt 72; $i++) {
    try {
        $response = Invoke-WebRequest -Uri 'http://localhost:5173' -UseBasicParsing -TimeoutSec 3
        if ($response.StatusCode -eq 200) { $ready = $true; break }
    } catch { }
    Start-Sleep -Seconds 5
}

& docker compose ps
if ($ready) {
    Write-Host 'WebGIS siap: http://localhost:5173' -ForegroundColor Green
    Start-Process 'http://localhost:5173'
} else {
    Write-Host 'Frontend belum merespons. Periksa log dengan: docker compose logs --tail=100 backend' -ForegroundColor Red
}
