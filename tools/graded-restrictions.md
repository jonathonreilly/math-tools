---
name: "Rank lost by overlapping polynomial restrictions"
does: "Bound the lost rank of quadratic and cubic tests on binary subspaces using separate intersection dimensions and one mixed dimension."
use_when: "A new subspace meets a direct sum diagonally, making the total intersection a poor estimate of higher-degree dependence."
kind: algebraic
field: "Finite geometry and arithmetic statistics"
status: proved
checked: "CHECKED by Codex. Reconstructed the contraction argument, a strict example and the exponent cancellation. Arithmetic distribution estimates are separate."
source: "https://hexagonmath.org/2612.07214v1 Vol. IV §13, first dependent space, (ST8)–(ST10)"
found: 2026-12-28
---

## Statement

**PROVED.** Let \(V=\mathbb F_2^n\) and \(W_1,\ldots,W_m\) be \(d\)-spaces in direct sum \(U\). Add a distinct \(d\)-space \(W\). Put \(a_i=\dim(W\cap W_i)\), \(t=\dim(W\cap U)-\sum_i a_i\). For \(j=2,3\) let \(r_j\) be the rank of simultaneously restricting all functions represented by square-free polynomials of degree at most \(j\) with zero constant to these \(m+1\) spaces. Set
\(g(b)=2b+2\binom b2+\binom b3\).
Then
\[
 (m+1)g(d)-r_2-r_3\le 2t+\sum_i g(a_i).
\]
For two independent uniformly random polynomials from the two indicated spaces of functions, the probability of simultaneous vanishing on this tuple is \(2^{-r_2-r_3}\).

## Why it works

**CHECKED.** Restrict with the degree filtration. In degree \(s\) the relation \(x^2=x\) kills repetitions modulo lower degree. The associated graded dual map adds the exterior inclusions \(\bigwedge^s W_i,\bigwedge^s W\to\bigwedge^s V\). For \(s\ge2\), contract a sum of tensors from the old summands by any linear functional annihilating \(W\). If the sum lies in \(\bigwedge^s W\), the contraction vanishes. Its components lie in independent spaces \(\bigwedge^{s-1}W_i\), so each vanishes separately. In adapted bases each original tensor therefore lies in \(\bigwedge^s(W_i\cap W)\). Only degree one sees the mixed dimension \(t\). Lifting independent images degree by degree bounds the true rank from below.

**PROVED / CHECKED.** For uniform \(W\) a specified pattern costs at most a fixed \(m\)-dependent constant times
\[
 2^{\sum_i a_i(d-a_i)-(\sum_i a_i)(n-d)-t(n-(m+1)d)}.
\]
Choose subspaces inside each summand, then \(t\) quotient dimensions in the old span, and require containment in \(W\). The binary Gaussian binomial coefficients differ from the corresponding leading powers by bounded factors. After paying the rank loss, the exponent per \(a_i\) becomes
\(-a_i[\Delta+(d-a_i)(d+a_i-3)/6]\), \(\Delta=n-d-g(d)/d\). Near \(6n=d^2+9d+8\) on the \(\Delta\ge0\) side, every nonzero \(a_i<d\) costs order \(d^2\) or more for large \(d\). Mixed dimensions cost \(n-(m+1)d-2\) each. This is exactly the first rejection needed in [the Poisson test](first-dependent-tuple.md).

## Limits

**CHECKED.** The inequality can be strict. For the two coordinate lines in a binary plane and the diagonal, \(x_1x_2\) vanishes on both axes and restricts to a linear generator on the diagonal, restoring rank unseen in the graded map. Counting all later dependent extensions as though the earlier spaces remained direct would invalidate the estimate.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED.** No direct use. Binary constraints can encode center parity, while the essential weight and the neutral spectrum survive that projection.
