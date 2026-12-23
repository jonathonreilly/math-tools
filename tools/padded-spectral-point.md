---
name: Power normalization under tensor padding
does: Restricts a spectral point to fewer tensor factors and recovers additivity despite incompatible direct sums.
use_when: Adding one-dimensional factors respects products and restrictions but destroys direct-sum identities.
kind: comparison
field: Asymptotic tensor rank
status: proved
checked: Codex checked the two binomial bounds, zero exponent and the three-leg product.
source: https://arxiv.org/pdf/2612.34058 §4 Theorem 3 pp. 11–14 and §5 Theorem 5 pp. 14–15
found: 2026-12-22
---

## Statement

PROVED (with earlier versions credited in §4) — Fix a field and finite leg set \(X\), \(|X|\ge2\). A spectral point \(\phi\) on finite tensors is monotone for independent linear maps on legs, multiplicative for legwise tensor product, additive for direct sum, and gives value two on the two-term diagonal tensor. For \(\varnothing\ne A\subseteq X\), pad by one-dimensional factors, and put
\[
a_A=\log_2\phi(\operatorname{pad}\Delta_A),\qquad
\Delta_A=\sum_{i=1}^2\bigotimes_{j\in A} e_i.
\]
If \(a_A>0\), then \(\psi(T)=\phi(\operatorname{pad}T)^{1/a_A}\) is a spectral point on \(A\). For \(a_A=0\) every padded nonzero tensor has value one. Set \(a_\varnothing=0\). The \(a_A\) are monotone and subadditive on intersecting sets.

## Why it works

CHECKED — Restrict a larger diagonal by summing away unwanted legs. To join intersecting diagonals project to equal labels on the overlap. Tensor powers and dyadic comparison force \(\psi(\langle r\rangle)=r\) for diagonal size \(r\). At exponent zero the same comparison before normalization and the tensor-rank bound give one.

For \(a=a_A>0\), put \(s=\psi(S),t=\psi(T)\), \(p=\psi(S\oplus T)\). Each binomial block \(b_j=\binom nj s^jt^{n-j}\) is realizable by restriction of the \(n\)th power, so \((s+t)^n\le(n+1)p^n\). Conversely a padded direct sum is a restriction of a direct sum of padded terms by folding the unused legs. Thus \(p^{na}\le\sum b_j^a\le(n+1)(s+t)^{na}\). Roots remove both losses.

## Limits

Directly commuting padding with sums adds dimensions to missing legs. The proof needs arbitrarily high powers. A semidiversity satisfying only the set inequalities need not supply a spectral point. I did not check the external Euclidean construction.

## Tried on

- Yang–Mills (2026-12-22) — No direct use. Rank ignores the sizes of positive transfer eigenvalues. Diagonals with entries \(1,\epsilon\) and \(1,1\) have equal rank for every \(\epsilon>0\).
- Matrix multiplication exponent (2026-12-22) — The three padded pair diagonals multiply to the two-by-two multiplication tensor by labeling the three shared indices. CITED Strassen duality then identifies the supremum of the three pair values’ sum with the exponent. Finding stronger spectral points is the remaining work.
