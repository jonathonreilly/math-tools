---
name: Packing repeated failures through overlapping descendants
does: Bound the total mass of bad parents by charges separating returns below chosen descendants.
use_when: Each parent has one favorable subcell but the chosen subcells can overlap for arbitrarily many generations.
kind: counting
field: Quantitative rectifiability
status: proved
checked: CHECKED by Codex by grouping along individual nested chains including equal endpoint generations
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Riesz-transforms-and-uniform-rectifiability-in-higher-codimension-September-24-2026/paper.pdf §7, finite seed charging lemma
found: 2026-12-22
---

## Statement

**PROVED** In a nested measurable partition of a finite-measure root $R$, write $k$ for increasing integer depth. For each member $Q$ of a finite family $\mathcal F$ select a descendant $S(Q)$ (possibly itself) of depth at most $k(Q)+N$, with $\mu(Q)\le M\mu(S(Q))$, $N\ge0$ integral and $M\ge1$. A family $\mathcal O$ has total mass $\le K\mu(R)$. Whenever $Q,Q'\in\mathcal F$, $Q'\subseteq S(Q)$ and $k(Q')>k(S(Q))$, require some $T\in\mathcal O$ containing $Q'$ with $k(S(Q))\le k(T)<k(Q')$. Then
$$
 \sum_{\mathcal F}\mu(Q)\le M(N+1)(1+K)\mu(R).
$$

## Why it works

**CHECKED** Choose one charge for each eligible pair. At $x$ list just the parents whose selected cell contains $x$. Group from the earliest remaining parent through its selected depth inclusive. At most $N+1$ parents enter. Each next group starts strictly deeper, inside that selected cell. The half-open depth intervals supplying charges are disjoint, so the number of groups is at most one plus charge multiplicity at $x$. Integrate and use the parent ratio.

## Limits

**ARGUED** The charge must sit on the same chain. An arbitrarily deep cheap descendant can make both $M$ and $N$ unbounded. I did not rederive the geometric oscillation packing that supplies $K$ in the application.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), worth testing on a nested partition of boundary histories. Require a fixed positive fraction of good histories within bounded depth and charge each later relapse to a measured conditional variance increment. Check a persistent neutral label first. A relapse with no increment invalidates this application.
