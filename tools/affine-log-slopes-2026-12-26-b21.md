---
name: Polyhedral approximation of logarithmic directions
does: Approximate logarithmic directions by finitely many active slopes and keep bounded monomial flows away from zero.
use_when: You need every active face to give the right monomial ordering, even close to a tie.
kind: construction
field: Reaction network dynamics
status: proved
checked: CHECKED by Codex by hand for the one-sided drift, tie and first-contact arguments. Earlier slope construction taken as cited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Boundedness-and-persistence-of-weakly-reversible-mass-action-systems-September-25-2026/paper.pdf §2 Lemma 2.1 and Corollary 2.2 | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-Permanence-in-Weakly-Reversible-Mass-Action-Systems-October-5-2026/permanence.pdf §2, §3 comparison directions | https://doi.org/10.5281/zenodo.25652646 §§2.2, 3.1–3.6, pp. 5–11
found: 2026-12-26
---

## Statement

**CITED** (earlier slope theorem). Fix $m\ge1$, $a<b$ real and any $E:[a,b]^m\to(0,\infty)$. There are finitely many labels (at least one) with slopes $r\in[a,b]^m$ independent of $h$ and offsets $c_r(h)=o(h^a)$ as $h\downarrow0$. Write $F_h(x)=\min_r(r\cdot x+c_r(h))$. For all sufficiently small $h>0$, every minimizer at $x=(h^{p_i})$ satisfies $\|p-r\|_\infty<E(r)$ for every $p$ in the cube. More strongly, if one label stays active along $h_n\downarrow0$, $p_n\to p$ in the limit cube, the same strict bound holds at the limit even for approaches from outside.

For a finite set $D$ of nonzero comparison vectors take $E(r)$ the minimum of $1/2$ and $|r\cdot v|/(2\|v\|_1)$ over $v\in D$ with $r\cdot v\ne0$. Every such nonzero comparison has the correct sign and $|p\cdot v|$ is bounded below by a single positive constant, half the least nonzero absolute slope comparison (use 1 in the empty case).

**PROVED** (one-sided application, Theorem 1). For a finite system
$\dot x=\sum_e k_e(t)x^{y_e}\nu_e$, with $y_e,\nu_e\in\mathbb R^m$, $x^y=\prod_i x_i^{y_i}$, assume measurable rates in $[k_-,k_+]$ almost everywhere, $0<k_-\le k_+<\infty$. For each $r\ge0$, discard terms with $r\cdot\nu_e=0$. Among those left, every minimizer of $r\cdot y_e$ must have $r\cdot\nu_e>0$. Fix $0<\delta_0\le M$. Every global positive locally absolutely continuous solution with $x_i(0)\ge\delta_0$ and $x_i(t)\le M$ for all $i,t\ge0$ has $x_i(t)\ge\epsilon>0$ uniformly over all such solutions and rates. Only the data just fixed enter $\epsilon$.

## Why it works

Fix $t=\min p_i$ first. Start with $(t\mathbf1,0)$. For $k=1,\ldots,m-1$ choose decreasing $\beta_k\in(t,b)$ with $\beta_k-t$ below every tolerance at the preceding type. On each $k$-subset recurse on $[\beta_k,b]^k$ with the other entries set to $t$ in the tolerance. Subtract $h^{\beta_k}$ from each returned offset. Stop immediately for $t=b$ or $m=1$.

**CITED** (construction). Comparison with the constant-vector slope forces each raised exponent in the limit to be at least $\beta_k$. If another exponent exceeds $\beta_{k+1}$, raising it too costs $o(h^{\beta_{k+1}})$ and earns $h^{\beta_{k+1}}$, strictly defeating type $k$. At $k=m-1$ the leftover exponent is $t$. The outside-approach clause justifies recursion at equality.

For each fixed label the set of limits of active sequences in the cube is closed by diagonal selection. Bad limits form a compact set missing the slice $\min p_i=t$. Extend to an interval about $t$, shrinking its right endpoint $R$ so local offsets are $o(h^R)$. Select a finite cover, delete contained intervals, sort by centers. Choose cuts $q_j$ in consecutive overlaps strictly between centers. Shift family $j$ by $-\sum_{i<j}h^{q_i}$. Above its right cut the next family's shift wins. Below its left cut the previous family's smaller slope wins on the largest coordinate. At equality both intervals are valid. A constant-label subsequence gives the uniform version.

**CHECKED** (new application). Normalize $u=x/(2M)$, scaling each rate by $(2M)^{\sum_i y_{e,i}-1}$, and take common bounds $\ell,L>0$ enclosing the new rates. Use $[0,1]^m$ and include every coordinate vector and every nonzero source difference in $D$. Cap the common comparison margin $H$ at 1. At an active $r$ choose a single positive minimizer $f$ when any $a_e=r\cdot\nu_e$ is negative. Every negative term has $u^{y_e}\le h^H u^{y_f}$. Thus $r\cdot\dot u\ge u^{y_f}(\ell a_f-Lh^H\sum_{a_e<0}|a_e|)$. Choose $h$ small for the finite slope list and $h^H<\delta_0/(2M)$.

Until first contact with $u_i=h$, all active derivatives are nonnegative almost everywhere, so the finite minimum is nondecreasing even at ties. Initially $p_i=\log_h u_i<H$ forces every active slope zero by the coordinate comparisons. That constant branch bounds the minimum above forever, so must still minimize at contact. There $p_i=1$ contradicts tolerance at zero. Take $\epsilon=2Mh$.

## Limits

No regularity of $E$ or lower bound on its infimum is needed. The tolerance is evaluated at the slope. A zero comparison gives no order. No effective size or scale bound follows for arbitrary $E$. The upper bound is an input. This argument gives no uniformity as $m$, the rate ratio or the list of exponents diverges. No source Lean project replayed.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, untested. Fit a fixed list of positive blocked amplitudes to monomials and seek a concave barrier in the amplitudes. Reject if new comparisons proliferate with refinement or a needed sign occurs only at a slope tie. The construction alone is group blind.
- Yang–Mills (2026-12-26) · ARGUED, untested. The new test is to list minimal nonzero terms for each nonnegative slope of a proposed finite flow, including ties. A tied outward term or a rate tending to zero kills this certificate. No such closed Wilson flow has been derived.
- Persistence conjecture (2026-12-26) · ARGUED. For weakly reversible systems this handles the bounded positive case. To use this particular proof without a supplied upper bound, first control escape to infinity.
