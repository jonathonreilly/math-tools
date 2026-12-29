---
name: Type witnesses in a nonorthogonal tensor power
does: Force a high-fidelity vector to overlap a word of a prescribed rare type and bound the complementary truncation error.
use_when: Product branches have constant real pair overlap and a rare branch gives a stronger lower bound.
kind: comparison
field: Quantum information
status: proved
checked: CHECKED by Codex using the two eigenvalues of the single-copy Gram matrix.
source: https://github.com/JRMark-Lab/math-physics-papers/blob/b2b1dffe16b9f97d216e1ab7b96c71dce1f6df52/papers/2026/005-geometric-price/paper.tex §4 word lemma and §5 truncation step
found: 2026-12-26
---

## Statement

PROVED. Take three unit vectors \(T_i\) with common real off-diagonal inner product \(u>-1/2\), write \(T_y=\bigotimes_{k=1}^n T_{y_k}\), \(\Omega=\sum_iT_i/\sqrt{3(1+2u)}\) and \(\rho=(1+2|u|)/(1+2u)\). Use bits for binary relative entropy \(D\). Fix \(\alpha>0,\ 2/3<p\le1\). If \(D(p\|1/3)+\log_2\rho<\alpha\), for all sufficiently large \(n\) every unit \(R\) with squared fidelity at least \(1-2^{-\alpha n}\) to \(\Omega^{\otimes n}\) has, for **each** specified letter, a word with exactly \(\lceil pn\rceil\) occurrences and
\[
 |\langle T_y,R\rangle|^2\ge\tfrac14((1+2u)/3)^n .
\]
Conversely for \(1/3<p_0<1\), squared distance to the span of the single sum retaining all words of maximum frequency at most \(p_0\) is at most \(3\,2^{-n(D(p_0\|1/3)-\log_2\rho)}\) for the target itself.

## Why it works

CHECKED. Align phase, giving squared vector error at most \(2^{1-\alpha n}\). The Gram eigenvalues are \(1+2u,1-u,1-u\), so all squared word errors sum to at most \((1+2|u|)^n2^{1-\alpha n}\). Missing every witness would consume a quarter of the target overlap squared per word. The class fraction at \(s=\lceil pn\rceil\) is at least \(2^{-nD(s/n\|1/3)}/(n+1)\) by changing the binomial parameter to its mode \(s/n\). This contradicts the budget. For truncation apply the same Gram norm to the omitted coefficient vector and sum three binomial tails.

## Limits

The two exponent thresholds differ when overlaps are negative. No uniformity at equality, no orthogonality of type sums and no verification of the external tensor conversion claims.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Untested for a decomposition into flux words. Kill if the physical Gram norm divided by the coherent row sum grows faster than the available error exponent. No such product decomposition identified.
