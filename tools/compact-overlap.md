---
name: Compact clipping and diametral directions
does: Convert precompactness in measure into a sharp half-mass bound after finitely many sign tests.
use_when: Large spikes obstruct norm compactness but a fixed integrable cap restores it.
kind: bound
field: Real L1 geometry
status: proved
checked: CHECKED by Codex by direct overlap and finite-rank quotient estimates.
source: [Compact clipping, weak neighborhoods and both curves](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exact-asymptotic-moduli-in-a-Daugavet-subspace-of-L1-September-27-2026/build/sections/moduli.tex)
found: 2026-12-22
---

## Statement

PROVED · Let $E$ be an infinite-dimensional closed real subspace of probability $L^1$ with inherited norm and unit ball totally bounded in measure. For unit $x$, $t>0$, define $H$ and $D$ by applying $\sup_F\inf_{y\in S_F}$ respectively to $(\|x+ty\|+\|x-ty\|)/2-1$ and $\|x+ty\|-1$, over closed finite-codimensional $F\subset E$. Then $H\ge\max(t/2,t-1)$. If also $\|I+T\|=1+\|T\|$ for all rank-one $T$ on $E$, equality holds and $D=(t-2)_+$ at every center.

## Why it works

Clip $y$ in sign at height $|x|/t$ to $C(y)$. The clips are norm precompact by domination and measure precompactness. Kill the signs of an $\epsilon$-net of clips by linear constraints on $y$. For a unit surviving $y$ and its nearest net point $b$,
$$
\|C(y)\|_1-\epsilon\le\|b\|_1=\int\operatorname{sgn}(b)(b-y)\le\epsilon+1-\|C(y)\|_1.
$$
The averaged excess is $t(1-\|C(y)\|_1)$ by the real scalar identity. Take $\epsilon\downarrow0$, and use the triangle inequality for $t-1$.

CITED and reproved · Daugavet weak-neighborhood lemma. Each relative weak neighborhood of $x$ in the ball contains $v$ almost distance two from $x$ (fit a convex combination of slices inside it and choose slice members successively almost additive to the current sum starting at $-x$). For any finite-rank projection $P$ with kernel $F$, force $P(v-x)=o(1)$. Then $z=(1-P)(v-x)$ has length tending to two and $\|x+z\|\le1+o(1)$. Interpolate to $z$ then use the triangle inequality beyond it. For $y=z/\|z\|$, this gives the one-sided upper bound $1+(t-2)_++o(1)$ and the other endpoint is at most $1+t$. The matching lower bound for $D$ follows by killing a normer of $x$ and using reverse triangle inequality.

## Limits

The subspace can change with the accuracy, center and radius. The clip need not lie in $E$. Complex phases invalidate the scalar equality.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED No direct bound. Before replacing all interface tests by finitely many, seek many independent sign modes under the marginal. Uniformly separated clipped signs defeat the required compactness.
