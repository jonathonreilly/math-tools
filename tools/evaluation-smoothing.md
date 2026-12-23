---
name: Smoothing by regular combinations of point evaluations
does: Point samples with possibly singular weights certify the exact flat limit of a local algebra.
use_when: The desired inverse system has a basis of finite differences but direct ideal flatness is awkward.
kind: construction
field: Algebraic geometry
status: proved
checked: Image lattice and dual dimension test by Codex (hand check)
source: https://hexagonmath.org/2612.05809v1 §5.2, Lemmas 5.2–5.3, pp. 20–22
found: 2026-12-22
---

## Statement

PROVED. Let $O=k[t]_{(t)}$, $L=k(t)$, $P=k[y_1,\dots,y_n]$. Take $b$ points of $O^n$ distinct over $L$. Let $V\subset P^*$ have dimension $b$ and be stable under polynomial contraction. Suppose each basis functional is the reduction of an $L$-linear combination of these evaluations taking values in $O$ on every monomial. Then the evaluation image of $O[y]$ in $O^b$ is a finite free algebra with generic fibre $L^b$ and special fibre $P/V^\perp$.

## Why it works

CHECKED. Interpolate a coordinate idempotent at each distinct generic point by multiplying separating linear factors. This gives rank $b$, and a submodule of $O^b$ is free. Each regular combination descends to the image and then its reduction. Its pullback is the specified functional. Independence and dimension show that these are the entire special dual. The kernel is exactly their common annihilator.

## Limits

Individual weights may have poles. Checking regularity only on the displayed generators is insufficient. In the paper Boolean cube nodes are supplemented by displaced double-literal nodes and control directions. I did not reproduce the complete list of differences.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. Algebraic regularity at a parameter does not provide volume-uniform analytic bounds.
- Smoothability of finite schemes (2026-12-22) — ARGUED. Try the criterion when the proposed number of distinct moving nodes already equals the target length.
