---
name: Resultant corrections with whole conjugacy classes
does: Turn moment bounds on an integral symmetric matrix into a tail count even when a dual inequality fails at algebraic roots.
use_when: A polynomial majorant loses near a few algebraic integers and logarithmic penalties can make up the loss.
kind: bound
field: Spectral graph theory
status: proved
checked: CHECKED by Codex by factoring the characteristic polynomial and counting the exceptional wedges.
source: https://doi.org/10.5281/zenodo.25652637 §2, Lemmas 2.1–2.2, pp. 5–6 and §2.3
found: 2026-12-26
---

## Statement

**PROVED.** For the adjacency matrix $A$ of a nonempty simple graph of maximum degree at most an integer $d\ge2$, let
\[
q=a+bx+cx^2+e((4d-1)x^2-x^4)-gx^3+j((4d-1)x^2-x^4+x^3)
\]
with $c,e,g,j\ge0$, $j=0$ for even $d$. Choose distinct monic irreducible integer polynomials $P_i$ of positive degree with all roots real, weights $w_i\ge0$, and $h>0$. Set $\ell(0)=0$, $\ell(t)=\log|t|$ otherwise. Write
$F=q-h\,1_{x<-\sqrt{d-1}}-\sum_i w_i\ell(P_i)$.
Require $F\ge0$ on $[-d,d]$ away from the roots and $\sum_{P_i(\alpha)=0}F(\alpha)\ge0$ separately for each $i$. Then
\[
h\,\#\{\lambda<-\sqrt{d-1}\}/n
\le a+cd+2d^2e+(2d^2+d-1)j
\]
with multiplicity. A right side below $h/2$ excludes half the spectrum.

## Why it works

**CHECKED.** For each $P_i$ remove its full power from $\chi_A$. The product of $|P_i|$ over remaining eigenvalues is the absolute value of a nonzero integer resultant. Removed roots contribute zero to the modified log sum. Each exceptional conjugacy class occurs with common multiplicity, so the packet tests suffice.

For degrees $d_v$ and common-neighbor counts $t_{vu}$,
$\operatorname{tr} A^4=\sum_v(2d_v^2-d_v)+\sum_{v\ne u}t_{vu}(t_{vu}-1)$.
Subtracting $\operatorname{tr} A^3$ replaces the last summand on adjacent pairs by $t(t-2)$. Its only negative value is $-1$ at $t=1$. For odd $d$ at most $d-1$ neighbors per vertex have that value, since otherwise the neighborhood is a perfect matching of odd order. Use $4dd_v-2d_v^2\le2d^2$.

## Limits

A real matrix without a monic integral characteristic polynomial loses the arithmetic correction. Rounding to a rational grid incurs a denominator penalty. I did not verify the paper's individual small-degree dual tables.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Direct route failed at the hypothesis. Wilson transfer eigenvalues have no supplied integral characteristic polynomial. An integer matrix of representation multiplicities omits the coupling weights.
