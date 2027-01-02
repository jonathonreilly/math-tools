---
name: Witnessing projective order by exterior pairings
does: Detect a nonscalar power on a quotient using a small invariant block and an invertible table of external tests.
use_when: A quotient is defined by an unknown radical but closed evaluations are computable.
kind: rigidity
field: Quantum representations
status: proved
checked: CHECKED by Codex using direct linear algebra and the repeated eigenvalue exception. Twist matrices at specific levels were not replayed.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/amu-infinite-image.html §§4–5 and 7, AK 5.2, AK 8.24, AK 9.29
found: 2026-12-28
---

## Statement

**CITED** AK 5.2 supplies the block test used in §4. **CHECKED** projective form. Let \(B:V\times W\to\mathbb C\) be bilinear, with left radical \(R\). Let \(T\) preserve \(R\) and induce an automorphism on \(V/R\). Pick \(x_j\in V,\ y_i\in W\), \(1\le i,j\le d\), with \(G_{ij}=B(x_j,y_i)\) invertible. Suppose \(Tx_j-\sum_k M_{kj}x_k\in R\) for all \(j\). Then every scalar power of the induced map restricts to the same scalar power on the matrix \(M\). Thus infinite projective order of \(M\) suffices for infinite projective order on the quotient.

## Why it works

**CHECKED**. A dependence modulo \(R\) gives \(Gc=0\). The block therefore injects and intertwines. In dimension two put \(s=(\operatorname{tr}M)^2/\det M\). For eigenvalue ratio \(z\), \(s=2+z+1/z\). Finite projective order forces \(s\in[0,4]\) in every complex embedding of its number field, because \(z\) is a root of unity. Even at \(s=4\) a nontrivial Jordan block survives all powers in characteristic zero. For instance \(\left(\begin{smallmatrix}1&1\\0&1\end{smallmatrix}\right)^n\) retains the entry \(n\).

A second test from §7 needs no invariant block. For each \(n>0\) find two pairs with nonzero original pairings and unequal ratios \(B(T^n x,y)/B(x,y)\). This also excludes a scalar power.

## Limits

Computing \(G^{-1}(B(Tx_j,y_i))_{ij}\) without proving invariance can just give a compression. Infinite ordinary order is insufficient, as \(2I\) shows. §4 uses three classes at the exceptional level 10. The translation hypothesis in AK 9.29 is substantive.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28).** As a falsifier only, use a table of reflected boundary pairings at time \(D\) to detect a second substantial direction. Test the smaller eigenvalue after orthonormalizing in the original metric and dividing by the full trace. Mere invertibility survives arbitrarily small weights. **CHECKED** quantitative version. Let \(\rho=T^D/\operatorname{Tr}T^D\ge0\) be trace class of trace one. If the smaller eigenvalue of the compression to two orthonormal trial states is at least \(b>0\), the second true eigenvalue is at least \(b\) by min–max. Hence the top eigenvalue \(p\) lies in \([b,1-b]\). Since the remaining eigenvalues have sum \(1-p\),
\[
1-\operatorname{Tr}\rho^2\ge2p(1-p)\ge2b(1-b).
\]
The [box weight](../work/2026-12-24/b00/transfer.md) on shape \(j\) is \(2^{3-j}\). If \(2^{3-j}2b(1-b)>1/100\), this candidate box fails. The compression need not be invariant for this one-sided test. No such Wilson block has been exhibited.
- **ARGUED · Andersen–Masbaum–Ueno conjecture.** Seek a small stable block for one pseudo-Anosov word and a specialization with trace ratio outside the interval for all large levels. The first test is closure modulo the radical.
