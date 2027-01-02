---
name: Facet height obstruction for word growth
does: Bound the asymmetry of a growth numerator without requiring normality of the step polytope.
use_when: A word ball embeds in a dilated lattice polytope and a high facet is easier to find than all missing points.
kind: counting
field: Lattice polytopes
status: proved
checked: Rounding sandwich and subleading coefficients by Codex (hand check)
source: https://hexagonmath.org/2612.09509v1 §2, one-sided comparison, and §4 for facet computation
found: 2026-12-29
---

## Statement

PROVED for the cyclotomic example. CHECKED general form. Let a finite step set $M$ generate a rank $r\ge2$ lattice $L$ as an additive monoid, with $0$ interior to $C=\operatorname{conv} M$. Let $W(k)$ count elements of length at most $k$, $\sum W(k)z^k=h(z)/(1-z)^{r+1}$. For each facet $F$, take its primitive lattice height $b_F$ and intrinsic normalized volume $v_F$ (a unimodular simplex has volume one). Then
$$2h'(1)-rh(1)\ge\sum_F(b_F-1)v_F.$$
One height above one rules out a palindromic $h$ **of degree $r$**.

## Why it works

CHECKED. Put $E(k)=|kC\cap L|$. Round down coefficients of each representation by steps. The remainder lies in the finite lattice intersection with $\sum_{v\in M}[0,1]v$ and needs at most a fixed $c$ steps. Hence $E(k-c)\le W(k)\le E(k)$ for $k\ge c$. CITED Hilbert series for the semigroup with steps and a waiting move, and Ehrhart reciprocity. The sandwich gives $h(1)=r!\operatorname{vol}C=\sum b_Fv_F$ by pyramids. Compare second coefficients using only the upper bound. Multiplying them by $2(r-1)!$ gives $(r+1)h(1)-2h'(1)\le\sum v_F$.

PROVED extra degree test. If nonzero words' endpoints in each ball occur in free orbits of size divisible by a prime $p$, then $h\equiv(1-z)^r\bmod p$. A palindromic numerator with constant term 1 keeps its degree on reduction.

## Limits

The constant shift controls only the leading term. A height-one polytope gives no strict obstruction here. I did not replay the 105th-root table or the polar adjacency enumeration.

## Tried on

- Yang–Mills (2026-12-29), ARGUED. No use seen. The pressure defect needs cancellation much finer than a relative volume asymptotic.
