---
name: A density obstruction at an injective branch point
does: Rule out positive-area density points by transporting them to a critical point where only one sheet is allowed.
use_when: Bounded-degree returns have a definite modulus collar but may be branched.
kind: rigidity
field: Holomorphic dynamics
status: proved
checked: Codex checked the sheet disjointness, Jacobian factor and forward area inequality.
source: https://arxiv.org/pdf/2612.37276 §2, Lemmas 2.1–2.2 and §4, PDF pp. 1–2 and 5
found: 2026-12-29
---

## Statement

PROVED. Let $S\subset\mathbb C$ be measurable. If a holomorphic germ $g$ of local degree $d\ge2$ at $c\in S$ is injective on $S$ near $c$, then the upper area density of $S$ at $c$ is at most $1/d$.

Consequently $x$ cannot be an area density point of $S$ if proper holomorphic maps $F_n:V_n\to W'_n$ between Jordan disks have uniformly bounded degree, $x\in V_n$, $\operatorname{dist}(x,\partial V_n)\to0$, $F_n(S\cap V_n)\subset S$, and there are Jordan disks $W_n\Subset W'_n$ containing both $F_n(x)$ and $c$, with $\inf_n\operatorname{mod}(W'_n\setminus\overline W_n)>0$ and $b_n=\operatorname{dist}(c,\partial W'_n)\to0$.

## Why it works

CHECKED. Write $g=g(c)+\phi^d$ in a conformal coordinate centered at $c$. Rotating the image of $S$ by the $d$ roots of unity produces disjoint sheets away from zero. The distortion of area and of squared radius both tend to $|\phi'(c)|^2$. A half-open sector attains the bound for $z^d$.

CITED · Modulus separation, Koebe and the bounded-degree shape lemma used on p. 2 give an intermediate disk whose pullback component at $x$ has diameter $r_n\to0$ and maps onto a region containing $B(c,\eta b_n)$. Above that ball $|F'_n|\le Cb_n/r_n$. The forward area formula bounds the area missed by $S$ in the ball by $C^2(b_n/r_n)^2|B(x,r_n)\setminus S|=o(b_n^2)$, contradicting the first part.

## Limits

The bound concerns a set on which the germ is one-to-one. Without the collar or degree control the forward derivative estimate is missing. I did not check the cited dynamical puzzle construction for persistent recurrence.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. No use seen for the pressure bound. A Weyl-chamber quotient has a related sheet count but provides neither holomorphic return maps nor a spectral estimate.
