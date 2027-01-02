---
name: Hausdorff large deviations by charging isolated outliers
does: Lift a one-point log-speed deviation principle to compact sets with an additive cost outside a compulsory core.
use_when: A rare shape of a cloud can be witnessed by a few extreme points at each fixed resolution.
kind: concentration
field: Geometric probability
status: proved
checked: CHECKED by Codex by a disjoint witness count and an independent block lower bound under the explicit core hypotheses.
source: https://arxiv.org/pdf/2612.36001v1 Assumption 1 and Theorem 1, pp. 4–5 and 12–14
found: 2026-12-26
---

## Statement

PROVED. Let $X_i$ be iid in $\mathbb R^d$, $b_n>0$. Assume $X_1/b_n$ satisfies a large deviation principle at speed $\log n$ with lower semicontinuous rate $q$ (open lower and closed upper bounds). Suppose $E=\{q\le1\}$ is compact, $\{q<1\}$ dense in $E$, and $\inf_{\mathrm{dist}(x,E)\ge\delta} q(x)>1$ for every $\delta>0$. On nonempty compact sets with Hausdorff distance, the cloud of the first $n$ scaled samples has the same speed and rate
$$I(K)=\begin{cases}\sup_{F\subset K\setminus E,\ F\ \mathrm{finite}}\sum_{x\in F}(q(x)-1)&E\subset K,\\+\infty&\text{otherwise}.\end{cases}$$
The lower bound holds on opens and the upper on compacts. If $q$ has compact sublevels the upper holds on closed sets and $I$ has compact sublevels.

## Why it works

CHECKED. Omitting a neighborhood of a point with $q<1$ costs at most $\exp(-n^c)$ for some $c>0$. To hit $k$ disjoint outlier balls, assign them distinct samples in at most $n^k$ ways. This gives the subtraction of one per witness. For a finite-cost set only finitely many outliers matter outside each fixed core neighborhood. Give each its own positive fraction of indices. Restrict every point to the allowed neighborhood of $K$ (probability tending to one by the strict separation assumption). Under that conditioning the samples remain independent and a ball of original mass $p$ is hit within its block of size $m$ with probability at least $(1-e^{-1})\min(1,mp)$. Subtract the superpolynomial probability of missing a finite cover of the core. Compact sublevels of $q$ also bound escape by a union bound.

## Limits

ARGUED. Multiplicities disappear under this metric. A continuum of exterior points costs infinity. I did not check Proposition 1 deriving the core assumptions from goodness alone or the conditional limit claims.

## Tried on

- **Yang–Mills (2026-12-26)** — ARGUED, failed as a direct defect-count estimate. Coincident defects collapse to one in the cloud, and disjoint plaquette blocks need not be independent. Even a one-point tail needs a cutoff-uniform rate on the scale of the log number of placements.
