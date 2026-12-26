---
name: Injective moments with one extra formal row
does: Obtain exact homogeneous equations at full dimension by contracting a row that cannot itself be sampled.
use_when: Orthogonality constrains products of phase characters and separate samples can collide.
kind: algebraic
field: Complex Hadamard matrices
status: proved
checked: CHECKED by Codex by conditioning on the other rows and checking the two-column normalization.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exact-Fourier-certificates-for-complex-Hadamard-matrices-of-order-six-September-24-2026/Exact-Fourier-certificates-for-complex-Hadamard-matrices-of-order-six-September-24-2026.pdf — §2, contraction, equality partitions and single-matrix certificate (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exact-Fourier-certificates-for-complex-Hadamard-matrices-of-order-six-September-24-2026/build/sections/02-pair-moments.tex#L25-L170)
found: 2026-12-26
---

## Statement

PROVED for $d=6$. CHECKED for every $d\ge2$. Let $H$ have unit-modulus entries and $H^*H=dI_d$. For an integer $p\times q$ matrix $A$ with zero row and column sums and $p,q\le d$, define $m(A)$ as the real mean of $\prod K_{\rho(i),\kappa(j)}^{A_{ij}}$, using independent uniform injections of the rows and columns into $d$ positions and an independent fair choice $K=H$ or $H^t$. Delete zero lines freely, and set $m(\varnothing)=1$. If row $i$ has just $+1,-1$ as nonzero entries, write $A_{i\to j}$ for adding it into row $j$ then deleting it. Then
$$
 (d+1-p)m(A)=-\sum_{j\ne i}m(A_{i\to j}).
$$
For a **formal** $p=d+1$, $q\le d$, the right side alone is zero. There is no $m(A)$ in this case. Columns work by transposition.

## Why it works

Fix all other row labels and every column label. Sum the missing factor over all physical rows. Orthogonality makes the sum zero. Occupied labels give exactly the merged terms. At saturation no unused label remains. For balanced column charges $a_j$ with $\sum_j a_j=0$, write $g(a)=d^{-1}\sum_k \prod_i K_{ik}^{a_i}$. Average the real product over orientations and simultaneous row permutations. For each partition of the $n$ sample positions into $b\le d$ blocks, sum charges within blocks and give that moment weight $(d)_b/d^n$, where $(d)_b=d!/(d-b)!$. CHECKED two samples give weights $1/d$ and $(d-1)/d$.

## Limits

These equations constrain actual moments without asserting that a formal solution is realizable. The paper adds an auxiliary square to a product square and uses the extra-row equations to reduce their average to zero. I checked how the ensuing dichotomy follows by permuting within the two sign triples, but did not replay the coefficient elimination in §6.

## Tried on

- Yang–Mills (2026-12-26). ARGUED no direct use of this phase version. SU(2) link entries can vanish, so inverse monomials and constant entry moduli fail. Polynomial conjugate entries would require new contraction rules.
- Mutually unbiased bases in dimension ten (2026-12-26). ARGUED test whether extra-row relations constrain balanced order-five products beyond ordinary contractions. Stop at a proposed degree if they add no rank after reducing by the other relations. Untested.
