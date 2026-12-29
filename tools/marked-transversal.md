---
name: Lifting a cyclic quotient tile with a displaced mark
does: Lift a tile to three dimensions while forcing every fully periodic real tiling to descend to the quotient.
use_when: A finite cyclic coordinate must be removed without creating periodic tilings by nonintegral shifts.
kind: rigidity
field: Discrete geometry
status: proved
checked: CHECKED by Codex — the difference probability, closed-boundary rounding, packing density and mark equation by hand
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-translational-tile-with-no-fully-periodic-tiling-in-dimension-three-September-23-2026/paper.pdf §§6–7, Rigid representatives through kernel descent
found: 2026-12-27
---

## Statement

PROVED. For $Q\ge1$ let $\pi:\mathbb Z^3\to\mathbb Z^2\times\mathbb Z/Q$ reduce the last coordinate and put $w=(0,0,Q)$. Let $F$ be finite nonempty containing zero and choose a section $U$ over $F$ containing zero. For sufficiently large $m$, take one integer representative $t(v)$ per residue mod $m$ so the nonzero-residue representatives $T_*$ have differences covering every $d\notin m\mathbb Z^3$ with $\|d\|_\infty\le m$. Put $T_0=T_*\cup\{t(0)\}$, $T_1=T_*\cup\{t(0)+mw\}$ and
$$T=T_1\cup\bigcup_{u\in U\setminus\{0\}}(mu+T_0).$$
A unique-sum tiling by $F$ lifts to one by $T$ and to an almost-everywhere translational tiling by $T+[0,1]^3$. A full-rank lattice periodic tiling by this thickening, even with real shifts, forces a finite-index periodic tiling by $F$.

## Why it works

PROVED. Choose $t(v)=v+mh_v$ with independent uniform $h_v$ in $\{-2,\ldots,2\}^3$ and standard residue digits. Translation by $d$ modulo $m$ gives at least $\lfloor m^3/3\rfloor-1$ disjoint pairs avoiding zero. Each realizes $d$ with probability at least $(3/25)^3$, enough to union bound over $(2m+1)^3$ vectors. Lift translation set $A$ to $m\pi^{-1}A$. The shifted marks merely permute along kernel orbits.

CHECKED. For a hypothetical periodic assembly decompose into $T_i$ pieces. Two centers with difference in the closed radius-$m$ sup box off $m\mathbb Z^3$ force overlap. Round to an integer vector at distance strictly below one, choosing at least one nonmultiple coordinate (round a nonmultiple toward the interior if necessary). The common cubes then overlap in positive volume. Side-$m$ cubes at the centers therefore pack. Their volume equals that of each piece, so periodicity forces coverage by integration over a period cell. Local finiteness gives a closed cover and connected intersection graph. Intersecting centers differ by grid vectors, hence centers form a whole translated grid. In grid units let $b$ indicate type one. Each mark cell has multiplicity $1-b(a)+b(a-w)=1$, forcing invariance. The now periodic type-one set tiles with $U$ and projects exactly.

## Limits

Full periodicity is used for the density equality. Individual periods are allowed. The construction promises neither connectedness nor a small tile. I did not audit the separate Sudoku encoding in full.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · No direct use. This is hard exclusion at unit multiplicity.
- Periodic tiling for general planar measurable tiles (2026-12-27) · ARGUED · The analogous lift would need a suitable one-dimensional base with a finite cyclic factor. A finite-range strip encoding admits periodic repetition by a finite-state cycle, killing that route.
