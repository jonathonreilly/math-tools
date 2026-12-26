---
name: Extracting defect pairs while preserving an additive test
does: Bound a neutral marked partition sum by a permanent via a weight-preserving switch on two copies.
use_when: A defect is the unique end of a disagreement strand and squared local weights still admit positive pairings.
kind: bound
field: Six-vertex model
status: proved
checked: Local pairing weights, switch and observable preservation by hand (Codex)
source: https://hexagonmath.org/2612.08056v1 §2.1, Lemma 2, and §5.1, pp. 3–4 and 9
found: 2026-12-26
---

## Statement

PROVED. Use square-lattice six-vertex configurations in an even square with neighboring dangling boundary legs paired in order, one incoming and one outgoing per pair. Each ordinary vertex has two in and two out. Give cyclically alternating vertices weight $1\le c\le\sqrt2$, others one. Split distinct edges at their midpoints into two outward arrows at sources $u_i$ and two inward at sinks $v_i$, $k$ of each, with no extra mark factor. Let $Z(S)$ be the sum divided by the vacuum sum, $C(u,v)=Z(+u,-v)$. Then
\[
 Z(S)\le\operatorname{per}(C(u_i,v_j))=\sum_\pi\prod_i C(u_i,v_{\pi(i)}).
\]
In the first step $Z(S)Z(\varnothing)\le\sum_j Z(S\setminus\{u_1,v_j\})C(u_1,v_j)$ one can insert the same nonnegative function of the sum of the two arrow fields on both sides before integration.

## Why it works

CHECKED. Mark just copy one. Color each half-edge by agreement. The ice equations imply separate balance by color. For a single color expand squared weights with each turn pairing weighted $c^2/2$ and the crossing $1-c^2/2$. Two turns can realize an alternator, a turn and crossing a nonalternator. For two colors pair within each, keeping the original product. Swapping copies on one disagreement path preserves weights including at revisits. Its unique ends are a source and a sink. It moves both marks, preserves the arrow sum and can be followed backwards. Drop the image restriction and iterate for the untested bound.

## Limits

The crossing weight becomes negative past $\sqrt2$. A test of one copy alone need not survive. No vacuum scaling hypothesis is required for this finite statement. I did not verify the full punctured-plane limit.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Test a positive expansion of the squared Wilson plaquette weight with locally balanced colors. A common sign flip when the two unsigned trace factors differ changes the product, so the naive center-sign version fails. A pairing representation retaining the continuous variables is open.
