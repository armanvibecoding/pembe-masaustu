# 💗 Pembe Masaüstü — Pudra Rosé (Claude kurulum talimatı)

Sen Claude'sun ve bu repoyu kullanıcının Windows 11 bilgisayarına kuruyorsun.
Hedef: masaüstünü **pudra pembe, divasal** bir görünüme getirmek — pembe bar, pembe
Discord, pembe Spotify, pembe duvar kâğıdı. Türkçe konuş, adımları sırayla yap,
her adımın sonunda "oldu" de.

> Not: Bu bir tema paketidir. Hiçbir şey kullanıcının hesabını/şifresini istemez.
> Discord ve Spotify'a sadece **görünüm** teması ekler.

## 0. Önce kontrol
- İşletim sistemi Windows 11 olmalı (bar Windows 11 içindir).
- PowerShell komutlarını sen çalıştır. Kullanıcıya iş bırakma; sadece Discord/Spotify
  giriş ekranı gibi **hesap** gereken yerde "sen gir" de.

## 1. Pembe bar + duvar kâğıdı (tek komut)
Repo klasöründe şu betiği çalıştır — Smooth barını kurar, pembe ayarı koyar,
başlangıca ekler, duvar kâğıdını ayarlar, barı başlatır:

```powershell
powershell -ExecutionPolicy Bypass -File ".\kur\kur.ps1"
```

Bittiğinde ekranın altında yüzen, açık pembe bir bar görünür. Görünmezse
`%LOCALAPPDATA%\Programs\Smooth\smooth.exe` dosyasını elle çalıştır.

## 2. Discord'u pembe yap (Vencord)
Vencord, Discord'a tema eklemeyi sağlayan popüler, güvenli bir araçtır.

1. Discord kurulu değilse kur: `winget install -e --id Discord.Discord`
2. Vencord'u kur (resmî yükleyici):
   ```powershell
   $v = "$env:TEMP\VencordInstaller.exe"
   Invoke-WebRequest "https://github.com/Vencord/Installer/releases/latest/download/VencordInstallerCli.exe" -OutFile $v
   & $v -install
   ```
   (GUI yükleyici açılırsa "Install Vencord" de.)
3. Temayı yerine koy:
   ```powershell
   $t = "$env:APPDATA\Vencord\themes"; New-Item -ItemType Directory -Force $t | Out-Null
   Copy-Item ".\discord\PudraRose.theme.css" $t -Force
   ```
4. Kullanıcıya: **Discord > Ayarlar > Themes > "Pudra Rosé"** kutusunu işaretle.
   (Discord kapalıysa aç; Vencord yüklenince Themes menüsü gelir.)

## 3. Spotify'ı pembe yap (Spicetify)
Spicetify, Spotify masaüstü uygulamasını temalamanın standart yoludur.

1. Spotify kurulu değilse kur: `winget install -e --id Spotify.Spotify` (bir kez aç-kapat).
2. Spicetify'ı kur:
   ```powershell
   iwr -useb https://raw.githubusercontent.com/spicetify/cli/main/install.ps1 | iex
   ```
3. Temayı koy ve uygula:
   ```powershell
   $s = "$env:APPDATA\spicetify\Themes\PudraRose"; New-Item -ItemType Directory -Force $s | Out-Null
   Copy-Item ".\spotify\PudraRose\*" $s -Force
   spicetify config current_theme PudraRose color_scheme "Pudra Rose"
   spicetify backup apply
   ```
   Spotify yeniden başlar, pudra pembe olur.

## 4. Hareketli Bibble duvar kâğıdı (Lively) 🫧
Pembe gökyüzünde yüzlerce minik **Bibble**'ın süzüldüğü canlı duvar kâğıdı. Performans dostu (30fps tavan, tam ekran oyunda durur).

1. Lively Wallpaper'ı kur: `winget install -e --id rocksdanister.LivelyWallpaper`
2. Lively'yi bir kez aç (sistem tepsisine yerleşir), sonra canlı duvar kâğıdını ayarla:
   ```powershell
   $lively = "$env:LOCALAPPDATA\Programs\Lively Wallpaper\Livelycu.exe"
   & $lively setwp --file "$((Resolve-Path .\duvar-canli\index.html).Path)"
   ```
   (Livelycu bulunamazsa: Lively penceresinde **+** > `duvar-canli\index.html` dosyasını seç.)
3. Lively > Ayarlar > Performans: **"Tam ekran uygulama açıkken duraklat"** açık olsun.
Zayıf PC'de daha da hafif: `duvar-canli\index.html` içindeki `var FPS = 30;` satırını `24` yap.

## 5. Son kontrol (kullanıcıya göster)
- Bar: ekranın altında, açık pembe. Saat/hava/müzik görünüyor mu?
- Duvar kâğıdı: hareketli, pembe gökyüzünde yüzen Bibble'lar (Lively çalışıyorsa).
- Discord: açık pembe arka plan.
- Spotify: açık pembe arayüz.
Hepsi tamamsa "💗 Masaüstün hazır" de.

## Sorun olursa
- **Bar çıkmadı:** `smooth.exe`yi elle çalıştır; görev çubuğunu gizlemek için Smooth'un
  kendi ayarını bırak, zorlama.
- **Vencord Themes menüsü yok:** Discord'u tam kapat (sistem tepsisinden çıkış) ve aç.
- **Spicetify "spotify bulunamadı":** Spotify'ı bir kez aç, kapat, sonra `spicetify backup apply`.
- **Pembeyi beğenmedi:** `smooth\config.toml` içindeki `accent` değerini değiştir
  (ör. canlı pembe `#ff2e93`), Smooth'u yeniden başlat.

## Pembeyi geri almak (istenirse)
- Bar: `%LOCALAPPDATA%\Programs\Smooth\smooth.exe` sil + başlangıç kısayolunu kaldır.
- Spotify: `spicetify restore`
- Discord: Themes'te kutuyu kaldır (ya da Vencord'u kaldır).

Lisans/kaynak: bar programı Smooth, GPLv3 — bkz. `smooth/KAYNAK.md`. Temalar ve betik
bu reponundur (MIT, bkz. `LICENSE`).
