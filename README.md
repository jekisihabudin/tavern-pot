# Tavern Pot

Community crowdfunding pots on [Gno.land](https://gno.land) — create a pot,
gather GNOT, claim when the goal is met, or donors refund after the deadline.
No custodian, no fees, all rules enforced by the realm itself.

Built for the Gnome Tavern hackathon (DoraHacks). The realm renders its own
Markdown UI via `Render()`, so pots are browsable directly on gnoweb with no
separate frontend.

## Live deployment (Onyx testnet)

- Realm: `gno.land/r/g187u6fy4vw0tgfeg9a46rylqukh8f2py2pqmsck/tavernpot`
- gnoweb: https://onyx.testnets.gno.land/r/g187u6fy4vw0tgfeg9a46rylqukh8f2py2pqmsck/tavernpot
- Deploy tx: `EFA675E86C5E8B72076589DFAFEAFA9C8A78BC075C333001A38288B4A824D1D2`
  (height 1802841, success)
- Demo video: https://youtu.be/Ewsqh82auHw
- DoraHacks build: https://dorahacks.io/build/54351 (submitted, Under Review)

> Status (verified 17 Dec 2026): the package was enabled by an approver and
> the realm went live on Onyx on 14 Dec 2026. Pot #1 "Demo: Community Tavern
> Fund" is seeded and renders on gnoweb as open, raised 0 / 1,000,000 ugnot (1 GNOT goal).
> The realm source in this repo is exactly what was deployed; the test file
> additionally covers the contribute/claim and refund money paths (4/4 local
> tests, below).

## How it works

1. `CreatePot(title, goal, durationDays)` — open a pot. `goal` is in ugnot
   (1 GNOT = 1,000,000 ugnot); deadline is `durationDays` from now.
2. `Contribute(id)` — send ugnot with the call to back the pot. Only direct
   user calls (`maketx call`) are accepted, so the amount credited is exactly
   the coins that landed in the realm (`unsafe.OriginSend()` + `IsUserCall()`
   check — this blocks phantom payments from other realms).
3. `Claim(id)` — the creator withdraws the full raised amount once
   `raised >= goal`.
4. `Refund(id)` — if the deadline passes with the goal unmet, every donor
   reclaims their full contribution.
5. `Render("")` — Markdown list of all pots: title, creator, raised/goal,
   and status (`open` / `goal reached` / `claimed` / `expired (refund open)`).

Edge cases enforced by panics: empty title, non-positive goal/duration,
contributing after the deadline or to a claimed pot, claiming before the
goal or by a non-creator, double claim, refunding before the deadline,
refunding a pot that reached its goal, refunding with no contribution.

## Run the tests

Requires the Gno toolchain (`gno`, `gnokey`, `gnodev`) built from
https://github.com/gnolang/gno.

```sh
# from a checkout of gnolang/gno, with this package under examples:
cp -r tavernpot <gno-checkout>/examples/gno.land/r/<your-address>/tavernpot
cd <gno-checkout>/examples/gno.land/r/<your-address>/tavernpot
gno test -v .
# PASS TestCreateAndRender, TestContributeAndClaim,
#      TestRefundAfterDeadline, TestValidationPanics (4/4, verified 12 Dec 2026)
```

Running inside the examples tree lets dependencies (`gno.land/p/nt/avl/v0`,
`gno.land/p/nt/ufmt/v0`) resolve locally.

## Try it locally

```sh
gnodev   # serves a local chain + gnoweb with the examples realms
```

Then open the realm page on the local gnoweb and use the function forms, or
call it with `gnokey maketx call` against your local node.

## Project layout

```
tavernpot/
  tavernpot.gno        realm source (CreatePot/Contribute/Claim/Refund/Render)
  tavernpot_test.gno   realm test
  gnomod.toml          module path
docs/
  VIDEO-SCRIPT.md      demo video script/storyboard
  SUBMISSION.md        DoraHacks submission text (submitted, build 54351)
```

## License

MIT — see [LICENSE](LICENSE).
