---
name: Elimination of a two-choice row by pair conflicts
does: Lower-bound a partition sum after removing a binary variable while keeping the degree budget.
use_when: A summed-out label induces a high-order interaction but the two possibilities each have unit mass.
kind: comparison
field: Extremal graph theory
status: proved
checked: Codex derived a scalar contraction proof and checked the degree accounting by hand
source: https://hexagonmath.org/2612.05701v2 §4 Theorem 4.3 and Lemma 4.4, pp. 4–5
found: 2026-12-22
---

## Statement

PROVED. On finitely many finite rows let labels have nonnegative masses \(m_x\) summing to 2 per row. For different rows give each pair symmetric conflict \(t_{xy}\in[0,1]\) with \(\sum_y m_yt_{xy}\le1\) (omit same-row terms). Sum over one choice per row the product of their masses and all pair factors \(1-t_{xy}\), obtaining \(Z\). If a row consists of \(p,q\) of unit mass each, delete it. Put \(a_x=t_{xp}, b_x=t_{xq}\) and replace surviving interactions by
\[
 1-t'_{xy}=(1-t_{xy})(1-a_x b_y-b_x a_y).
\]
The instance remains admissible and \(Z'\le Z\).

## Why it works

The extra weighted degree at \(x\) is bounded by \(a_x\sum_y m_y b_y+b_x\sum_y m_y a_y\le a_x+b_x\), exactly the budget released. Given the other choices it suffices to prove
\[
 \prod_{i<j}(1-a_i b_j-b_i a_j)\le\prod_i(1-a_i)+\prod_i(1-b_i)
\]
for \(a_i,b_i\ge0,\ a_i+b_i\le1\). The right counts complete abstention twice.

CHECKED. Scale one pair along its ray to sum \(s\in[0,1]\). The left is convex in \(s\) (products of nonnegative decreasing affine factors have nonnegative second derivative), the right affine. Check endpoints successively and drop zero pairs. For full coins write \(f(x,z)=xz+(1-x)(1-z)\). Merge \(x,y\) into \(r=xy/f(x,y)\), the zero denominator case being trivial. The right factors exactly as \(f(x,y)\) times the merged right. For every other bias \(z\), \(f(x,z)f(y,z)\le f(r,z)\). If \(x,y\) straddle \(1/2\), \(r\) lies between them, so the product is at most the smaller factor. Otherwise the product is convex in \(z\), and both endpoints work since \(f(x,y)\le1\). Induct to one coin, with the empty case immediate.

## Limits

This is a one-sided comparison. Repeated strict losses cannot give a close pressure estimate. The paper separates this lemma from the degree-two exhaustive argument. I did not replay the source Lean or its Python enumerations.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), failed for unconstrained signs. A center split gives two values but does not impose the unit degree budget. Test a spin coupled strongly to two neighbours, where the sum of their conflict probabilities can exceed one. Even if admissible, a one-sided partition bound does not control both tori with cancellation.
- ARGUED — Buys–Kang–Ozeki independent transversal conjecture. Test whether a nonbinary row can first be split or compressed at the same budget and with a count lower bound.
