# 💗 Pembe Masaustu — Pudra Rose kurucu (Smooth bari + duvar kagidi + tema dosyalari)
# Discord (Vencord) ve Spotify (Spicetify) programlarinin kurulumu CLAUDE.md'de.
$ErrorActionPreference = 'Stop'
$kok = Split-Path -Parent $PSScriptRoot
Write-Host "💗 Pembe Masaustu kuruluyor..." -ForegroundColor Magenta

# 1) Smooth bari
$hedef = Join-Path $env:LOCALAPPDATA 'Programs\Smooth'
New-Item -ItemType Directory -Force -Path $hedef | Out-Null
Copy-Item (Join-Path $kok 'smooth\smooth.exe') (Join-Path $hedef 'smooth.exe') -Force
$cfgDir = Join-Path $env:LOCALAPPDATA 'Smooth'
New-Item -ItemType Directory -Force -Path $cfgDir | Out-Null
Copy-Item (Join-Path $kok 'smooth\config.toml') (Join-Path $cfgDir 'config.toml') -Force
Write-Host "  ✓ Smooth bari + pembe ayar yerlestirildi"

# 2) Baslangicta acilsin
$start = [Environment]::GetFolderPath('Startup')
$ws = New-Object -ComObject WScript.Shell
$lnk = $ws.CreateShortcut((Join-Path $start 'Smooth.lnk'))
$lnk.TargetPath = (Join-Path $hedef 'smooth.exe')
$lnk.Save()
Write-Host "  ✓ Acilista baslayacak"

# 3) Duvar kagidi
$duvar = Join-Path $kok 'duvar\pudra-rose.png'
Add-Type @"
using System.Runtime.InteropServices;
public class W { [DllImport("user32.dll",CharSet=CharSet.Auto)] public static extern int SystemParametersInfo(int a,int u,string p,int f); }
"@
[W]::SystemParametersInfo(20,0,$duvar,3) | Out-Null
Write-Host "  ✓ Duvar kagidi ayarlandi"

# 4) Discord temasi (Vencord kuruluysa)
$venc = Join-Path $env:APPDATA 'Vencord\themes'
if (Test-Path $venc) {
  Copy-Item (Join-Path $kok 'discord\PudraRose.theme.css') $venc -Force
  Write-Host "  ✓ Discord temasi kopyalandi (Discord > Ayarlar > Themes'ten ac)"
} else {
  Write-Host "  … Vencord bulunamadi; Discord adimi CLAUDE.md'de" -ForegroundColor DarkYellow
}

# 5) Spotify temasi (Spicetify kuruluysa)
$spi = Join-Path $env:APPDATA 'spicetify\Themes\PudraRose'
if (Test-Path (Join-Path $env:APPDATA 'spicetify')) {
  New-Item -ItemType Directory -Force -Path $spi | Out-Null
  Copy-Item (Join-Path $kok 'spotify\PudraRose\*') $spi -Force
  Write-Host "  ✓ Spotify temasi kopyalandi (spicetify config + apply gerekli)"
} else {
  Write-Host "  … Spicetify bulunamadi; Spotify adimi CLAUDE.md'de" -ForegroundColor DarkYellow
}

# 6) Smooth'u baslat
Start-Process (Join-Path $hedef 'smooth.exe')
Write-Host "💗 Bitti! Bar ekranin altinda, pudra pembe." -ForegroundColor Magenta
