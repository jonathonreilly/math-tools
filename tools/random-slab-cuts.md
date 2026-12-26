---
name: Charging random cut multiplicity to descent height
does: Extract four macroscopic ascending pieces even from a multiply crossing bridge and bound the multiplicity of every output.
use_when: A deterministic cut can land in a long excursion and a single renewal count may be small.
kind: counting
field: Planar walks
status: proved
checked: CHECKED the slab invariant and the product of inverse-image counts by hand.
source: https://hexagonmath.org/2612.08242v1 §4 Three random cuts lemma and following span proposition
found: 2026-12-26
---

## Statement

PROVED. A strict honeycomb bridge runs between vertical-bond midpoints on levels 0 and $H\in[R,2R)$, all visited vertices strictly between, $R\ge20$. Use the height normalization in which consecutive horizontal cut lines are one unit apart and vertices are at heights $j+1/3,j+2/3$. Weight a path by $\rho^{\#\mathrm{vertices}}$, fixed $0<\rho<1$. Choose independent uniform integer levels in $[jR/4-R/20,jR/4+R/20]$, $j=1,2,3$. Cut in descending order on the first remaining piece.

The resulting ordered list has four ascending slabs of heights at least $3R/20$, alternating with three descents of spans $u_j\ge0$ (possibly empty). For any fixed output with locations retained, total input weight times cut probability is at most
$$C_\rho\prod_{\text{pieces}}\mathrm{weight}\ \prod_{j=1}^3(1+u_j)/R.$$
The same estimate holds after bounded local edits with a uniformly bounded reconstruction multiplicity and bounded span and length changes.

## Why it works

CHECKED. On a unique crossing cut at the port and record a zero descent. Otherwise take the last maximum before the last up-crossing, then the first minimum from this maximum to the end. The latter is below the level since a descent preceded the last crossing. Both outer pieces are ascending in the sense that endpoints realize their extrema. The next smaller cut still fits the first piece. Separation of the three windows and both ends gives the height bound. At most $1+u_j$ integer choices lie between each pair of extrema. Concatenation recovers the path, and at most six shared vertices change its weight.

## Limits

No monotonicity of internal paths follows. Absolute positions or bounded reconstruction data are needed. Large descents get no saving. The honeycomb application combines this with external avoidance tests and a joint local estimate, not reproduced in full.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED poor fit. A branched sheet can have many disconnected crossings with no ordered first piece. Test two parallel sheets before attempting any random cut estimate.
- Self-avoiding walk endpoint exponents (2026-12-26) — PROVED application under CITED hypotheses in the source. In another lattice first bound the number of local turn reconstructions.
