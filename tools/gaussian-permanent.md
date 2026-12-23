---
name: Symmetric-power conditioning of a Gaussian permanent
does: Compute a conditional permanent variance using a complete homogeneous symmetric polynomial.
use_when: Removing a row leaves independent Haar singular bases.
kind: algebraic
field: Random matrices
status: proved
checked: none
source: Hexagon 2612.04775v1 [Tom He, §2.1, (6)–(7)](https://hexagonmath.org/pdf/2612.04775v1#page=3) [2026-12-20 L352–355](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-20-astra63.md#L352-L355)
found: 2026-12-20
---

## Statement

Let $G$ be $n\times n$ iid standard complex normal with $E|G_{ij}|^2=1$, $X$ its first $m=n-1$ rows. Given $X$, $|\operatorname{per}G|^2/n!$ has law $V$ times a fresh mean-one exponential, $V=\sum_j|\operatorname{per}X_{\hat j}|^2/n!$ where $j$ indexes omitted columns. For eigenvalues $\lambda$ of $XX^*/n$, $E(V|\lambda)=h_m(\lambda)/E h_m(\lambda)$ with $h_m=[z^m]\prod_i(1-z\lambda_i)^{-1}$.

## Why it works

Expand in the missing Gaussian row. Matrix coefficients of the symmetric power between distinct occupations are permanents. Haar integration on both sides replaces rank-one projectors by normalized identities, leaving the trace including repeated occupations.

## Limits

A conditional mean gives no concentration. Dependent likelihood entries lack independent Gaussian singular bases.

## Tried on

- Yang–Mills mass gap (2026-12-20): Failed as a direct model for Wilson matchings. The [cycle trace](matching-cycles.md) still applies to likelihood kernels.
