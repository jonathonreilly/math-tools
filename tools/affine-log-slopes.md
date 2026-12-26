---
name: Polyhedral approximation of logarithmic directions
does: Realize a pointwise tolerance on exponent space by finitely many supporting slopes in the original coordinates.
use_when: You need every active face to give the right monomial ordering, even close to a tie.
kind: construction
field: Reaction network dynamics
status: proved
checked: CHECKED by Codex by hand at the recursion faces, interval cuts and ties.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Boundedness-and-persistence-of-weakly-reversible-mass-action-systems-September-25-2026/paper.pdf §2 Lemma 2.1 and Corollary 2.2 | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-Permanence-in-Weakly-Reversible-Mass-Action-Systems-October-5-2026/permanence.pdf §2, §3 comparison directions
found: 2026-12-22
---

## Statement

**PROVED.** Fix $m\ge1$, $a<b$ real and any $E:[a,b]^m\to(0,\infty)$. There are finitely many labels (at least one) with slopes $r\in[a,b]^m$ independent of $h$ and offsets $c_r(h)=o(h^a)$ as $h\downarrow0$. Write $F_h(x)=\min_r(r\cdot x+c_r(h))$. For all sufficiently small $h>0$, every minimizer at $x=(h^{p_i})$ satisfies $\|p-r\|_\infty<E(r)$ for every $p$ in the cube. More strongly, if one label stays active along $h_n\downarrow0$, $p_n\to p$ in the limit cube, the same strict bound holds at the limit even for approaches from outside.

For a finite set $D$ of nonzero comparison vectors take $E(r)$ the minimum of $1/2$ and $|r\cdot v|/(2\|v\|_1)$ over $v\in D$ with $r\cdot v\ne0$. Every such nonzero comparison has the correct sign and $|p\cdot v|$ is bounded below by a single positive constant, half the least nonzero absolute slope comparison (use 1 in the empty case).

## Why it works

Fix $t=\min p_i$ first. Start with $(t\mathbf1,0)$. For $k=1,\ldots,m-1$ choose decreasing $\beta_k\in(t,b)$ with $\beta_k-t$ below every tolerance at the preceding type. On each $k$-subset recurse on $[\beta_k,b]^k$ with the other entries set to $t$ in the tolerance. Subtract $h^{\beta_k}$ from each returned offset. Stop immediately for $t=b$ or $m=1$.

**CHECKED.** Comparison with the constant-vector slope forces each raised exponent in the limit to be at least $\beta_k$. If another exponent exceeds $\beta_{k+1}$, raising it too costs $o(h^{\beta_{k+1}})$ and earns $h^{\beta_{k+1}}$, strictly defeating type $k$. At $k=m-1$ the leftover exponent is $t$. The outside-approach clause justifies recursion at equality.

For each fixed label the set of limits of active sequences in the cube is closed by diagonal selection. Bad limits form a compact set missing the slice $\min p_i=t$. Extend to an interval about $t$, shrinking its right endpoint $R$ so local offsets are $o(h^R)$. Select a finite cover, delete contained intervals, sort by centers. Choose cuts $q_j$ in consecutive overlaps strictly between centers. Shift family $j$ by $-\sum_{i<j}h^{q_i}$. Above its right cut the next family's shift wins. Below its left cut the previous family's smaller slope wins on the largest coordinate. At equality both intervals are valid. A constant-label subsequence gives the uniform version.

## Limits

No regularity of $E$ or lower bound on its infimum is needed. The tolerance is evaluated at the slope. A zero comparison gives no order. No effective size or scale bound follows for arbitrary $E$.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, untested. Fit a fixed list of positive blocked amplitudes to monomials and seek a concave barrier in the amplitudes. Reject if new comparisons proliferate with refinement or a needed sign occurs only at a slope tie. The construction alone is group blind.
- ARGUED (2026-12-22) · Untested. For persistence beyond weak reversibility, the same slopes test whether every relevant face has inward drift. An outward tied face defeats this choice of barrier.
