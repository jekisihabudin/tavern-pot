# Tavern Pot — demo video draft (Gnome Tavern)

Target: 60–90 detik, English TTS narration + burned subtitles (Jeki tidak
narasi Inggris sendiri), 1280×720. Rekam setelah realm live di gnoweb;
kalau approver belum enable sampai 17 Des, pakai footage `gnodev` lokal +
tampilkan deploy tx hash — jangan pura-pura live.

## Storyboard

| # | Visual | Narration (EN) |
|---|--------|----------------|
| 1 | Judul "Tavern Pot — crowdfunding pots on Gno.land" di atas screenshot Render() | "Tavern Pot is community crowdfunding, as a Gno realm." |
| 2 | `CreatePot("Save the tavern", 1000000, 7)` — form gnoweb / terminal maketx | "Anyone can open a pot with a goal and a deadline." |
| 3 | Render() menampilkan pot #1, Raised 0 / 1000000 ugnot, status open | "The realm renders its own Markdown UI — no separate frontend." |
| 4 | `Contribute(1)` kirim 600000 ugnot, lalu akun kedua 400000 | "Anyone can contribute GNOT. Only direct user calls count, so credited amounts are always real coins." |
| 5 | Render() status berubah "goal reached" | "When the goal is met, the pot is ready." |
| 6 | `Claim(1)` oleh creator, saldo naik | "The creator claims the full amount. No custodian, no fees." |
| 7 | Pot kedua gagal target, deadline lewat, `Refund(2)` | "And if a pot misses its goal, every donor refunds in full." |
| 8 | Kode tavernpot.gno sekilas + `gno test` PASS | "Four functions, enforced by the realm itself, with tests passing." |
| 9 | End card: realm path + repo URL | "Tavern Pot — live on the Onyx testnet. Link in the description." |

## Checklist produksi

- [ ] Realm live (approver enable) ATAU fallback gnodev lokal — putuskan 17 Des
- [ ] Seed 1 pot contoh ("Save the tavern") sebelum rekam
- [ ] Screenshot/clip tiap langkah 2–7 (jangan screenshot diam mengaku demo —
      minimal ada perubahan state yang terlihat antar frame)
- [ ] TTS EN + subtitle dibakar, musik latar original/royalty-free pelan
- [ ] Export 1280×720 MP4, cek audio/subtitle sinkron
- [ ] Jeki upload YouTube (publik), link masuk SUBMISSION.md + DoraHacks
