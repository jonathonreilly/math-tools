---
name: Two-band signed probes under a positive budget
does: Bound a signed cross term from two upper bounds for nonnegative profiles.
use_when: The nuisance contribution can be measured separately in each band.
kind: comparison
field: Arithmetic geometry
status: proved
checked: 2511 T1 checked the centered identity only
source: [M18:1041–1218](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Riemann-hypothesis-for-elliptic-curves-over-Q-and-their-symmetric-powers-December-19-2026/build/main.tex#L1041-L1218), [Methods L146–157](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L146-L157), [check C131–137](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L131-L137)
found: 2026-12-19
---

## Statement

Let $Q$ couple two marginals, with bounded centered real probes $u,v$ of modulus at most $a,b$ respectively. If $E_Q[(a+u)(b\pm v)]\le ab+\epsilon_\pm$ for both signs, then $-\epsilon_-\le E_Q uv\le\epsilon_+$. A common width $w$ disappears from bounds $(w-\mu)\nu\le D\le w\nu+\sum\xi_I-R$, giving $R\le\mu\nu+\sum\xi_I$ before this test.

## Why it works

Make the two thicknesses nonnegative by a constant baseline. Their mixed overlap survives the marginal subtraction. Overlapping length-$h$ frequency intervals produces $(h-|d|)_+$ at shift $d$.

## Limits

Both signs must use the same coupling and centered marginals. Independent phase representatives can change the product trace. The scalar baseline needs its own estimate.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. Test reflected bins with identical pins. An order-one residual per link or bounds for finitely many characters do not pay the full sum.
