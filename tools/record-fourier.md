---
name: A Fourier bound for adaptively selected records
does: Bound the expected number of successful adaptive tests by record multiplicity times a low-degree small-set bound.
use_when: The tested coordinates depend on a transcript and conditioning on selection would bias the bits.
kind: concentration
field: Probability and quantum information
status: proved
checked: CHECKED the sum-of-squares argument for overlapping records and the product-amplitude obstruction.
source: https://arxiv.org/pdf/2612.36291v1#page=21 PDF pp. 21–23, Second construction, hybrid-query theorem, equations (3)–(4) and following proof
found: 2026-12-28
---

## Statement

**PROVED, abstracted.** On a finite uniform bit cube take finitely many records $r$ with occurrence probabilities $p_r(f)$ given the cube point $f$. Each record specifies a fixed set $U_r$ of $m$ coordinates and a target pattern $a_r$. For each fixed complement, write $p_r$ as a sum of squared moduli of Walsh polynomials in $U_r$ of degree $\le Q$, $Q\ge0$ integral. If $\sum_r p_r(f)\le M$ for all $f$, then
$$\sum_r E[p_r(f)\mathbf1_{\{f|_{U_r}=a_r\}}]\le M\,2^{-m}\sum_{j=0}^{\min(Q,m)}\binom mj.$$
In the paper each codeword enters at the first time $N-m$ distinct positions are covered, with verification appended so a successful word enters. A list bound per context controls the number of records on each run.

## Why it works

**CHECKED.** For one polynomial the evaluation vector has squared norm equal to the displayed binomial sum. Cauchy–Schwarz and orthogonality bound its point value squared by this sum times its mean square. Multiply by $2^{-m}$ before summing. Fix the complement separately for each record. Disjointness is unnecessary. The authors retain unnormalized branch amplitudes, so a measured history does not introduce a dividing polynomial.

## Limits

A degree bound on the probability itself is a different assumption. The factor is near one for degrees well above half the dimension. I checked the abstract inequality only, without auditing the protocol, resource estimates or physical implementation.

## Tried on

- Yang–Mills (2026-12-28). CHECKED · A direct low-degree test on bare center flips fails. Select $m$ links sharing no plaquette in a four-torus of side at least three, fix all other links and the unflipped representatives to identity. For independent signs $s_i$, the square root Wilson density is proportional to $\prod_i e^{3\beta s_i}$ since each link meets six plaquettes. Its squared Walsh coefficients after normalization have binomial degree with parameter $\sinh^2(3\beta)/\cosh(6\beta)\to1/2$. Thus even approximation at degree $(1/2-\delta)m$ for fixed $\delta>0$ loses asymptotically all squared norm as $m,\beta\to\infty$. This example rules out an exterior-uniform truncation. [Center-flip affinities](center-spectrum.md) remove the conditioning and the separation assumption. The same obstruction holds for U(1).
