<h1 align="center">💗 Pembe Masaüstü — Pudra Rosé</h1>
<p align="center">Windows 11 için pudra pembe, divasal bir masaüstü: yüzen pembe bar, pembe Discord, pembe Spotify, ışıltılı duvar kâğıdı.</p>

<p align="center"><img src="onizleme/bar.png" width="100%" alt="Pudra pembe bar"></p>

## Bu ne?
Bilgisayarını baştan aşağı **pudra pembe** yapan hazır bir paket:

- 🎀 **Pembe bar** — ekranın altında yüzen cam bar (Smooth); saat, hava, müzik, pil.
- 💬 **Pembe Discord** — Vencord ile pudra pembe tema.
- 🎧 **Pembe Spotify** — Spicetify ile pudra pembe arayüz.
- 🌸 **Pembe duvar kâğıdı** — yumuşak, ışıltılı.

<p align="center"><img src="onizleme/duvar.png" width="60%" alt="Pudra pembe duvar kâğıdı"></p>

## Nasıl kurulur? (en kolay yol)
Kod bilmene gerek yok. **Claude Code**'a bu repoyu ver, "kur" de:

1. Bu repoyu bilgisayarına indir (yeşil **Code > Download ZIP** → klasörü aç).
2. Claude Code'u o klasörde aç.
3. Şunu yaz: **"CLAUDE.md'yi oku ve pembe masaüstünü kur"**

Claude gerisini yapar: barı kurar, duvar kâğıdını koyar, Discord ve Spotify'ı pembeye
boyar. Hesabın/şifren hiçbir yerde istenmez.

## Elle kurmak istersen
Pembe bar + duvar kâğıdı için tek komut (PowerShell, repo klasöründe):

```powershell
powershell -ExecutionPolicy Bypass -File ".\kur\kur.ps1"
```

Discord ve Spotify adımları `CLAUDE.md` içinde yazılı.

## Rengi değiştirmek
`smooth/config.toml` içindeki `accent` değerini değiştir, Smooth'u yeniden başlat:
canlı pembe `#ff2e93`, pudra `#e86fa6`, gül kurusu `#c86a8a`.

## Lisans
- Temalar, betik, duvar kâğıdı, belgeler: **MIT** (`LICENSE`).
- `smooth/smooth.exe`: **Smooth 0.6.0**, GNU GPL v3 — ayrı proje, bize ait değil.
  Kaynak: https://github.com/fursonek/smooth · ayrıntı: `smooth/KAYNAK.md`.

💗 İyi eğlenceler.
