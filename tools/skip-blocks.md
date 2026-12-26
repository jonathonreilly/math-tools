---
name: Sparse block merging with a variance budget
does: Turn logarithmically decaying pair errors into a volume-uniform bound on cancellation.
use_when: Merges may skip levels and the usable log variance grows with scale but decreases with jump length.
kind: multiscale
field: Statistical mechanics
status: proved
checked: CHECKED by scan author by expanding the squared loss and checking the floor, final jump and padding constants.
source: https://arxiv.org/pdf/2612.40486v1 §III (8)–(28) pp. 3–5
found: 2026-12-26
---

## Statement

PROVED in the following application. In $\{1,\dots,L\}^d$ with free boundaries, integer $d,L\ge1$, take independent centered Gaussian Ising bonds of variance $|x-y|^{-\alpha}$ on unordered distinct pairs, $d<\alpha<2d$, zero field and Gibbs weight $\exp(\beta\sum J_{xy}\sigma_x\sigma_y)$, $\beta>0$. Let $Q$ be the site average of the product of two conditionally independent spins from the same disorder (two replicas). Put $A=2\log\beta-(\alpha/2)\log d\ge\max(2e,4\alpha\log2)$, $\gamma=1+(2d-\alpha)/(4\alpha)$. Then
\[
 1-E|Q|\le {2^{d+2}\over3^{1/4}}
 \sum_{j\ge0}\left({\log(A\gamma^j/2)\over A\gamma^j/2}\right)^{1/16}.
\]
The expectation includes disorder. Also $1-EQ^2\le2(1-E|Q|)$.

## Why it works

PROVED. Pad by zero to dyadic side $2^P<2L$. For children of side $2^p$ in a parent of side $2^{p'}$, let $q_i$ be the child averages including zeros. The square of $\operatorname{avg}|q_i|-|\operatorname{avg}q_i|$ is at most $2\operatorname{avg}_{i,j}(q_iq_j)_-$. No factor counting pairs remains. Split out independently on each cross bond the common variance $d^{-\alpha/2}2^{-\alpha p'}$. For that pair, features $\sigma_x\sigma_y/2^{dp}$ have total squared norm at most one and replica overlap $q_iq_j$. Apply [linear tilt positivity](overlap-score.md) with $\log V=T_p-\alpha(p'-p)\log2$, $T_p=A+(2d-\alpha)p\log2$.

CHECKED. Set $p'=\min(P,p+\lfloor T_p/(2\alpha\log2)\rfloor)$. Then $\log V\ge T_p/2$ and, unless finished, $T_{p'}\ge\gamma T_p$ since the floor retains at least half. Sum the mean losses with weights equal to parent volume divided by $L^d$. Padding costs at most $2^d$. Shortening the final step only improves the bound.

## Limits

This needs a direct estimate across skipped levels. Adding up adjacent-step estimates would still diverge. At $\alpha=2d$ the scale gain vanishes. No independence between block overlaps is used. The pair bound is imported from the same paper and has no Lean replay here.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, open as a test for ultraviolet transport. For a proposed comparison of *normalized* two-volume defects over $h$ blocking steps starting at inverse coupling $y$, check whether its error remains $O((\log y/y)^c)$, $c>0$, for $h$ a fixed fraction of $y$ in the direction of increasing $y$. A loss proportional to the number of links or inclusion of $h$ adjacent errors with $c\le1$ kills this use. A bounded sum alone cannot give a small initial defect. This step is group blind.
- Short-range spin-glass order, ARGUED, failed for direct use on separated children with no bonds.
