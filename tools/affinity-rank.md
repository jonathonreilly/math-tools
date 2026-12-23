---
name: Product affinity obstruction to approximate rank
does: Lower-bound complex approximation rank from the best product affinity of a probability table.
use_when: An interface is approximated by signed low-rank terms with entrywise absolute error.
kind: bound
field: Information theory and spin glasses
status: proved
checked: CHECKED by Codex — rederived the weighted norm bound and Hölder powers for complex matrices.
source: https://hexagonmath.org/2612.05721v1 — appendix on information across the central plane, approximation lower bounds
found: 2026-12-22
---

## Statement

PROVED. For a finite joint probability matrix $Q$, put $a=\|\sqrt Q\|_{\rm op}$ with entrywise square root. Equivalently $a$ maximizes $\sum\sqrt{Q_{ij}p_iq_j}$ over product laws. If $M$ is any complex matrix of that size and $s=\sum|M_{ij}|$, then
$$(\sum\min(Q_{ij},|M_{ij}|))^3\le a^2\operatorname{rank}(M)s^2.$$
In particular $\|Q-M\|_{\ell^1}\le\epsilon<1$ forces rank at least $(1-\epsilon)^3/[a^2(1+\epsilon)^2]$.

## Why it works

CHECKED. For $s>0$ delete zero rows and columns of $M$, and let $p,q$ be the marginals of $|M|/s$. The matrix $D_{ij}=M_{ij}/(s\sqrt{p_iq_j})$ has norm at most one by Cauchy under this law, so $\|D\|_F^2\le\operatorname{rank} M$. Bound each minimum by $Q_{ij}^{1/3}|M_{ij}|^{2/3}$. Hölder with exponents $3/2,3$ gives $s^{2/3}a^{2/3}\|D\|_F^{2/3}$. Removed entries contribute zero. For two copies, summing over the second pair turns each rank-one term on either crossed bipartition separating the retained indices into rank at most one.

## Limits

A lower bound only. Small affinity obstructs entrywise approximation, with no converse. I did not verify the spin-glass estimate of affinity.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. Open as a falsifier. Apply to coarse tables of two gauge-invariant slice records. If a proposed fixed-rank collar representation approximates the table in absolute sum but the affinity tends to zero, it fails. Test separated slices, since touching slices share ultraviolet data.
