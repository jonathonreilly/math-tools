---
name: Hall repair from a bound on prescribed coordinates
does: Replace all Hall inequalities by endpoint coverage and a single doubled coordinate in a large incidence subgraph.
use_when: Rows select one of two endpoints at each coordinate and agreement on many coordinates is rare.
kind: local-to-global
field: Graph theory
status: proved
checked: CHECKED by Codex. Verified the extremal inequality, including a sharper size threshold.
source: https://hexagonmath.org/2612.09669v1 §§2–5, prescribed digits, Hall lemma and moves.
found: 2026-12-28
---

## Statement

PROVED at $m\ge t-12$ for signed Hadamard rows of order $t\ge28$. CHECKED extension. Suppose a family of binary words of length $t\ge 4$ has at most $t/c$ words realizing any prescribed digits on $c\ge1$ distinct coordinates. Choose $m>t/2+1$ words and $m$ distinct endpoints $(i,b)$. Join word $w$ to $(i,w_i)$ if present. If each selected endpoint has a neighbor and both endpoints occur for some one coordinate, there is a perfect matching.

## Why it works

CHECKED. A Hall violator of size $s$ misses $c$ endpoints, so $s+c\ge m+1$. The double coordinate forces $s\ge2$ and endpoint coverage forces $c\ge2$. Missed digits specify $c$ distinct coordinates, hence $sc\le t$. Now $(s-2)(c-2)\ge0$ implies $s+c\le t/2+2$, a contradiction. For signed Hadamard rows, project the prescribed sign pattern extended by zeros onto all original rows. Squared inner products sum to $tc$ and each agreeing row contributes $c^2$ with at most one sign.

## Limits

ARGUED. A certificate at one position still needs an invariant strategy. The paper reserves a move above its usual double-edge budget only when untouched coordinates have spare witnesses of both digits. I checked the matching repair, not the formal game verification.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no use seen. Orthogonality of representation coefficients in expectation gives no such worst-case agreement inequality for boundary assignments.
