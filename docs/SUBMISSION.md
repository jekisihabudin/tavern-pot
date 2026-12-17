# DoraHacks submission draft — Tavern Pot (Gnome Tavern)

Deadline: 18 Dec 2026 08:00 WIB. Submitted as build 54351.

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
- Demo video: https://youtu.be/Ewsqh82auHw

**Honest status:** deployed to Onyx testnet on 12 Dec 2026 (tx above,
success), enabled by a package approver and live since 14 Dec 2026.
Pot #1 "Demo: Community Tavern Fund" is seeded (goal 1,000,000 ugnot) and
renders open at 0 / 1,000,000 ugnot (verified 17 Dec 2026). Local tests:
`gno test -v` 4/4 PASS — create/render, contribute+claim,
refund-after-deadline, validation panics.

**Submitted:** DoraHacks build https://dorahacks.io/build/54351
(Under Review at last check). Deadline 18 Dec 2026 08:00 WIB.
