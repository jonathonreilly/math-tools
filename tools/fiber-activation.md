---
name: Forcing a nonconstant output with uniform marginal counts
does: Use a mixed difference to exclude inactive histograms while retaining an explicit inverse for active blocks.
use_when: Exact coverage must detect a constant rule even though each one-coordinate marginal must stay uniform.
kind: construction
field: Additive tiling
status: proved
checked: CHECKED by Codex — the integer obstruction and inverse map on both block types by hand
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-translational-tile-with-no-fully-periodic-tiling-in-dimension-three-September-23-2026/paper.pdf §§4–5, Seed activation and Block inverse
found: 2026-12-27
---

## Statement

PROVED. On $P=\mathbb Z/a\times\mathbb Z/b$ with $a,b\ge2$, take the multiset with multiplicity $\mu=1+(\delta_0-\delta_1)\otimes(\delta_0-\delta_1)$, using point masses on each respective factor. For any nonnegative integer histogram $Q$ of total $D$, $Q*\mu\equiv D$ iff $Q(\alpha,\xi)=u(\alpha)+v(\xi)$ with nonnegative integer $u,v$. In particular $b>D$ and $a\nmid D$ exclude such a histogram.

For a compatible active construction index the $ab$ shifts by $\delta\in\Delta$, calling them $e_\delta$. Choose $\rho^a,\rho^b$ so $e_\delta^a+\rho^a(\delta)$ enumerates $\mathbb Z/a$ at fixed $e_\delta^b$, and conversely with $a,b$ interchanged. Let $K=\mathbb Z/r$ with $r$ coprime to $a,b$, $a,b$ coprime, and partition $K$ into labelled blocks of sizes $a$ or $b$. On each, $T(t)$ adds $t$ to the label cyclically, and $C$ puts the label in the corresponding coordinate of $P$, zero in the other. Choose $h(l,\delta)$ congruent to $l,\rho^a(\delta),\rho^b(\delta)$ modulo $r,a,b$ respectively. For every integer $x$ and $k\in K$,
$$(l,\delta)\mapsto (C(k-l)+e_\delta,\ T(x-h(l,\delta))(k-l))$$
is a bijection $K\times\Delta\to P\times K$.

## Why it works

CHECKED. Subtract the constant convolution to obtain zero mixed first difference. Choose $\alpha_0$ minimizing $Q(\alpha,0)$, then $u=Q(\cdot,0)-Q(\alpha_0,0)$ and $v=Q(\alpha_0,\cdot)$. Thus $D=b\sum u+a\sum v$. Conversely the mixed difference kills such sums. Marginal uniformity permits the two orderings even with duplicate shifts. A target $((A,B),q)$ with second component of label $y$ in an $a$-block specifies $e^b=B$, $e^a+\rho^a=A+x-y$, then source label $A-e^a$ in that block. Exchange the two coordinates for a $b$-block.

## Limits

This constructs one local permutation. Simultaneous compatibility needs shared coordinates. The paper uses regions of sizes $3,4,p^4-7$ and one cyclic output encoding inactive labels. I did not verify every joint seed case. Dropping integrality destroys the divisibility obstruction.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · No direct use. Haar weights give real-valued histograms and evade the arithmetic obstruction.
