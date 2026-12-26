---
name: Gaussian limit from moments against earlier coefficients
does: Derive an explicit joint characteristic-function bound from conditional moment errors without identically distributed inputs.
use_when: Successive observables commute and earlier unitary products are allowed test coefficients.
kind: concentration
field: Operator algebras and probability
status: proved
checked: CHECKED by Codex by summing the Taylor and coefficient errors with their distinct powers of the row length.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Tracial-projection-methods-and-uniform-property-Gamma-September-23-2026/paper.pdf — §11, conditional central limit construction (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Tracial-projection-methods-and-uniform-property-Gamma-September-23-2026/build/sections/11_unital_gamma.tex#L92-L194)
found: 2026-12-26
---

## Statement

PROVED implication. In a unital $C^*$-algebra $D$ let $A$ be a unital $C^*$-subalgebra and $\Lambda$ a family of tracial states. For an integer $N\ge1$ let $d_1,\ldots,d_N$ be commuting selfadjoints in $D\cap A'$ of norm at most $N$. Uniformly in $\tau\in\Lambda$ and contractions $b\in C^*(A,d_1,\ldots,d_{j-1})$ assume
$$
 |\tau(bd_j)|\le 3/N^3,\quad |\tau(b(d_j^2-1))|\le3/N^2,\quad \tau(d_j^4)\le3.
$$
For $\|a\|\le1$ in $A$, real $t$, $N\ge t^2/4$ and $S=N^{-1/2}\sum d_j$,
$$
 |\tau(ae^{itS})-\tau(a)e^{-t^2/2}|\le
 \frac{3^{3/4}|t|^3}{6\sqrt N}+\frac{3|t|}{N^{5/2}}
 +\frac{3t^2}{2N^2}+\left|(1-t^2/(2N))^N-e^{-t^2/2}\right|.
$$

## Why it works

At step $j$ use $b=a\prod_{i<j} e^{it d_i/\sqrt N}$. Taylor-expand just the next exponential. The linear and quadratic errors are $3|t|N^{-7/2}$ and $3t^2/(2N^3)$. The trace of the absolute cubic remainder is at most $|t|^3\tau(|d_j|^3)/(6N^{3/2})$, with $\tau(|d_j|^3)\le3^{3/4}$ by Hölder. Iterate the scalar multiplier $1-t^2/(2N)$ of modulus at most one. Commutation identifies the resulting product with the exponential of the sum. [Successive centering](centered-symmetry-sum.md) and cutting at $R=N$ explain the input exponents once earlier coefficients are included.

## Limits

CHECKED repeating one fair sign for all $j$ passes the unconditional moments but makes $S$ equal to $\pm\sqrt N$. Relative estimates are essential. The estimate is for fixed frequency and does not by itself supply a local central limit theorem. I did not check existence of the full triangular array in the paper's quotient.

## Tried on

- Yang–Mills (2026-12-26). ARGUED test many weak slab insertions against the product of previous twists. Even exact one-slab centering cannot rule out the repeated-sign case. Dependence across a periodic boundary would have to be bounded first. No direct pressure estimate.
