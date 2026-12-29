---
name: An alternating trace for commuting pencils
does: Extract an ordered nonvanishing product with linearly independent exponents from one varying joint eigenvalue tuple.
use_when: Triangularizing a commuting family changes the derivatives, or the coefficient matrices fail to commute.
kind: algebraic
field: Quantum cohomology and matrix differential forms
status: proved
checked: CHECKED by Codex for the degree-zero commutator cancellation, multiplicities, wedge signs and grading cost.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Generalized-Mukai-Conjecture-September-24-2026/build/sections/trace.tex#L15-L204 (§5, alternating trace and curve correspondences)
found: 2026-12-26
---

## Statement

**PROVED.** Let \(L/\mathbb C\) be a field extension, \(A_0,\ldots,A_r\in M_m(L)\) pairwise commuting, \(r\ge1\). Use Kähler differentials over \(\mathbb C\), with exterior products in the matrix product. Then
\[
 \Theta=\sum_{\pi\in S_r}{\rm sgn}(\pi)
 {\rm Tr}(A_0\,dA_{\pi(1)}\cdots dA_{\pi(r)})
\]
is invariant under simultaneous conjugation by any \(G\in GL_m(L)\), even when \(dG\ne0\). Over algebraically closed \(L\), if some joint diagonal tuple \(\lambda\) of \(A_1,\ldots,A_r\) is algebraically independent over \(\mathbb C\), one can choose \(A_0\) polynomial in these matrices over \(L\) with \(\Theta\ne0\).

In particular let \(L=\overline{\mathbb C(q_1,\ldots,q_r)}\), and take finite expansions \(A_j=C_j+\sum_{\gamma\in U}q^\gamma\gamma_j S_\gamma\) with constant complex matrices, \(U\subset\mathbb Z^r\). Under the preceding commuting and independence assumptions, some ordered \(S_{\gamma_1}\cdots S_{\gamma_r}\ne0\) has independent exponent vectors. If \(H\) is graded from \(0\) to \(n\) and \(S_\gamma\) shifts grade by \(1-d_\gamma\), then \(\sum(d_{\gamma_i}-1)\le n\).

## Why it works

**PROVED.** For an arbitrary one-form matrix \(K\), replace each derivative by \(B_j=dA_j+t[K,A_j]\). Differentiation and Jacobi give \([A_i,B_j]=[A_j,B_i]\). Differentiate the trace polynomial in \(t\) one position at a time.

**CHECKED.** At a position occupied by \(j\), rewrite
\[
 {\rm Tr}(A_0P[K,A_j]Q)
 ={\rm Tr}([A_j,A_0P]KQ)+{\rm Tr}(A_0PK[A_j,Q]).
\]
Only a degree-zero matrix moves cyclically. Expand the commutators. Terms at the other position \(i\) are unchanged on swapping labels \(i,j\), while the permutation sign reverses. The derivative vanishes. Set \(K=G^{-1}dG\).

**PROVED.** For each distinct tuple \(\mu\ne\lambda\) pick a separating coordinate \(i\) and multiply the factors \((A_i-\mu_i I)/(\lambda_i-\mu_i)\) to define \(A_0\). In an upper triangular basis, only the chosen diagonal contributes. Wedge reordering cancels the permutation sign, giving \(r!\,m_\lambda\,d\lambda_1\wedge\cdots\wedge d\lambda_r\ne0\) with multiplicity \(m_\lambda\). In the original basis each derivative term carries \(\sum_l\gamma_l\,dq_l/q_l\). A surviving summand needs a nonzero wedge and nonzero ordered product. Its total grade drop fits in \(n\).

## Limits

**CHECKED.** No idempotence of \(A_0\) or semisimplicity is required. Reordering the \(S_\gamma\) is unjustified. If \(A_0\) fails to commute, the displayed commutator expansion leaves an extra term. I did not check the geometric classification of the equality case.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** A commuting spectral family of finite Laurent pencils is missing for Wilson holonomies. The test detects support, with no lower bound on singular values. No direct application.
- **PROVED · Generalized Mukai inequality (2026-12-26).** With [shift-annihilator](shift-annihilator.md), \(d_\gamma\) is at least the pseudoindex \(\iota\) and \(r\) is the Picard rank. This gives \(r(\iota-1)\le n\).
