---
name: First-hit certificates with a bounded completion cost
does: Certify an infinite-horizon mean hitting cost from finite target unions and a common fallback path.
use_when: A finite scenario optimizer can miss constraints of zero probability and a time cutoff biases lower bounds upward.
kind: bound
field: Geometric search
status: proved
checked: Codex checked the closure in Eq. (26), Fatou direction and truncation factor.
source: https://arxiv.org/pdf/2612.35913v1 §2 Thms. 2.2 and 2.5–2.6, Cors. 2.7–2.8, pp. 12–15
found: 2026-12-26
---

## Statement

PROVED for forest escape. Let $K$ be a nonempty compact planar set of diameter at most $D$, with any Borel probability on scenarios $(x,R)\in K\times SO(2)$. A rooted unit-speed-or-slower continuous path $\gamma$ must meet every target $B_{x,R}=R^{-1}(\partial K-x)$. Minimize expected first hit over finite universally successful paths, writing $J_*$ for the infimum and $J_H$ for the version finishing by $H>D$.

For refining finite Borel partitions of scenario space into nonempty cells of vanishing maximum diameter, replace each cell $C$ by the union of targets over its **closure**, weighted by its probability. Keep zero-weight constraints. The minima $b_{n,H}$ for these relaxed problems increase to $J_H$. For any certified lower bound $b\le b_{n,H}$ and any prefix of length $l$ with survival function $S(t)=\Pr(\tau>t)$,
$$
\max(0,(1-D/H)b)\le J_*\le\int_0^l S(t)\,dt+D S(l),\qquad 0\le J_H-J_*\le D^2/H .
$$

## Why it works

CHECKED. After any prefix a straight segment of length $D$ finishes every survivor. Otherwise its two ends are interior and one could extend beyond the diameter. Truncating a near minimizer of cost $J$ at $H-D$ costs at most $J+DJ/(H-D)$ after completion. Let the optimization error vanish and use $J_H\le D$.

The target graph is closed. A subsequence of minimizing paths converges uniformly by equicontinuity and the fixed horizon. For each scenario, the witnesses in its successive closed cells approach it. Taking a subsequence realizing the lower limit of contact times proves feasibility and the pointwise lower semicontinuity needed for Fatou. Refinement only delays hits. For finite targets optimize over contact orders and points, weighting each chord by remaining mass. Recording actual first hits and replacing intervening arcs by chords proves equality of global optima.

## Limits

A local solution or a single order does not certify the lower bound. The horizon correction needs a universal, scenario-blind completion step. I did not verify the numerical optima.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. A rare bad block would need a uniformly priced repair independent of exterior data. Test that price under refinement before using a tail probability.
- Bellman’s forest problem (2026-12-26). ARGUED. For a specified starting law on a disk or triangle, sandwich a proposed mean optimizer by global cell bounds and validated prefix integrals. Untested here.
