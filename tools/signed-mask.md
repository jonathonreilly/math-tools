---
name: Logarithmic cost of conditioning on a large mask
does: Compare two polymer logarithms at the same signed field with a cost proportional to the number of revealed cells.
use_when: A large enclosed region changes field signs but only a small set of underlying inputs was exposed.
kind: multiscale
field: Statistical mechanics
status: proved
checked: CHECKED by Codex by the graded telescoping estimate, conditional on the rooted norms.
source: https://doi.org/10.5281/zenodo.25650536 §3, Lemma 3.1 and Prop. 3.2, pp. 6–8
found: 2026-12-26
---

## Statement

**PROVED** in the Ising coding using CITED polymer estimates. **CHECKED** abstract step. Take two lists of normalized polymer partition functions through size $j=0,\ldots,m$, with size marker $w$ per cell and a common site field $u$. Let $G_j$ be the difference of their logarithms and $G_{-1}=0$. Suppose

- deleting all polymers meeting a set of at most $Cn$ cells makes the lists identical, including pair interactions, and each cell deletion changes either log by at most $C$ in absolute coefficient norm at $|w|=2$, $\|u\|_\infty=r_j=r/\sqrt{j+1}$,
- increments $G_j-G_{j-1}$ have $w$-degree at least $j$ and $G_j(1,0)=0$.

Then for $h=\|u\|_\infty\le r_m/2$,
$$
|G_m(1,u)|\le (4C^2/r)nh\sum_{j\ge0}2^{-j}\sqrt{j+1}.
$$
In the paper use $u_y=\eta_y z_y$ with the recorded sign $\eta_y$. The remaining prohibition and its normalization cost a separate $O(|\Omega|4^{-m})$ in the log.

## Why it works

**CHECKED.** Deletion gives $\|G_j\|_{2,r_j}\le2C^2n$. At $w=1$ the increment costs an extra $2^{-j}$. Now remove the field-independent term, which vanishes there, gaining $h/r_j$. Both lists must carry the same sign pattern before deleting anything. Otherwise distant field insertions disagree even when the input laws coincide.

## Limits

The coefficient norm sums absolute coefficients times their polyradii. The rooted bound must hold during deletion. A bound on a single real-field partition function does not give it. I did not check the external coding construction or the full Wulff-profile lower bound.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, open as a remainder test. Transport a centre sign into a background plaquette field before comparing two seam expansions. Check that polymers disjoint from exposed cells still have identical weights, including those wrapping the torus. A winding sign or an error proportional to seam area with no compensating small field kills the estimate. The centre operation alone does not distinguish compact U(1).
