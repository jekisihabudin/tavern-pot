# DoraHacks submission draft — Tavern Pot (Gnome Tavern)

Deadline: 18 Dec 2026 08:00 WIB. Submit = klik Jeki. Draft ini siap copy.

**Title:** Tavern Pot — community crowdfunding pots on Gno.land

**Description:**

Tavern Pot is a Gno realm for simple, transparent community crowdfunding.
Anyone can open a pot with a goal and a deadline; anyone can contribute
GNOT. When the goal is met, the creator claims the funds. If the deadline
passes first, every donor can refund their full contribution — no custodian,
no fees, all rules enforced by the realm itself.

The realm renders its own Markdown UI via `Render()`, so pots are browsable
directly on gnoweb with no separate frontend. Contributions only accept
direct user calls, so credited amounts always match coins that really
landed in the realm.

**How it works:**

1. `CreatePot(title, goal, durationDays)` — open a pot (goal in ugnot).
2. `Contribute(id)` — send ugnot to back it.
3. `Claim(id)` — creator withdraws once the goal is reached.
4. `Refund(id)` — donors reclaim funds if the deadline passes unmet.

**Links:**

- Realm (Onyx testnet): https://onyx.testnets.gno.land/r/g187u6fy4vw0tgfeg9a46rylqukh8f2py2pqmsck/tavernpot
- Deploy tx: `EFA675E86C5E8B72076589DFAFEAFA9C8A78BC075C333001A38288B4A824D1D2`
- Repo: https://github.com/jekisihabudin/tavern-pot
- Demo video: *(BLOCKER — YouTube link belum ada; isi setelah Jeki upload, jangan submit sebelum terisi/dihapus sadar)*

**Honest status:** deployed to Onyx testnet on 12 Dec 2026 (tx above,
success). Onyx packages start inert and become callable after a package
approver enables them; if the realm page is not live yet at judging time,
the repo contains the exact deployed code plus passing local tests
(`gno test -v`: TestCreateAndRender PASS).
