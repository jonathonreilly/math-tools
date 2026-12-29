---
name: Distance witnesses for a polynomial matrix defect
does: Convert exclusion of small exact components into an extensive lower bound for a spectral residual.
use_when: An annihilating polynomial has fixed degree and a geodesic makes its highest power visible.
kind: local-to-global
field: Spectral graph theory
status: proved
checked: CHECKED by Codex by isolating a distance-four entry and verifying the component count.
source: https://doi.org/10.5281/zenodo.25652637 §4, Proposition 4.2, pp. 14–15 and Theorem 4.3
found: 2026-12-26
---

## Statement

**PROVED** for $p(t)=(t^2-d+1)(t^2-d^2)$, $m=4$, $d\ge3$. **CHECKED** general form. Let $A$ be adjacency of a finite nonempty simple graph of maximum degree $\le d$ for an integer $d\ge2$, and $p$ monic integral of degree $m\ge2$. Assume no connected component of order at most $B=1+d\sum_{j=0}^{m-2}(d-1)^j$ is both $d$-regular and annihilated by $p$. Then
\[
d-\operatorname{tr}(A^2)/n+\operatorname{tr}(p(A)^2)/n\ge 1/B.
\]

## Why it works

Charge vertex $v$ the integer $d-\deg v+\|p(A)_{v,*}\|^2$. On a larger component every radius-$(m-1)$ ball misses a vertex. A geodesic reaches some $w$ at distance $m$, where only the leading power contributes and counts at least one path. A smaller component pays at least one in total.

**PROVED** in the quartic example, annihilation on a connected regular component forces $A^2-(d-1)I$ to be the all-ones matrix on each two-step class. Indeed only eigenvalues $\pm d$ survive and the diagonal fixes the constant. In the bipartite case this gives a projective plane of order $d-1$.

## Limits

Requires discrete noncancelling path counts and an exclusion of small equality cases. The bound decays with $d,m$. The stronger sixth-moment estimate uses extra structure and is not checked here.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested on a bounded-degree recoupling graph. Kill if distinct shortest paths cancel or their weights tend to zero with refinement. Even a successful trace estimate would still require a physical spectral comparison.
- Finite projective plane problem (2026-12-26) · ARGUED, open. A regular incidence candidate of fixed order must have zero defect. An independent strictly positive defect there would exclude it. The hypothesis itself cannot be used to prove that exclusion.
