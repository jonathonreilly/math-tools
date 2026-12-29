---
name: Protecting a Laurent determinant against shell degeneracy
does: Separate a finite family of profiles from character-weighted shell sums for an arbitrary positive metric.
use_when: Individual lattice points cannot be resolved on a common quadratic shell.
kind: algebraic
field: Inverse spectral theory
status: proved
checked: CHECKED by Codex on the finite forbidden sets and downward uniqueness argument. No bounds on conditioning checked.
source: https://hexagonmath.org/2612.07504v1 — Appendix on finite profile spaces, protected Laurent monomial lemma · [TeX 10](../work/10.txt) line 449
found: 2026-12-27
---

## Statement

PROVED. Let \(Q\) be a positive definite real quadratic form on \(\mathbb R^d\). Let \(f_1,\ldots,f_s\) be linearly independent rational-valued functions on \(\mathbb Z^d\setminus\{0\}\), such that \(f_j(nv)\) is polynomial in \(1/n\) on each positive integer ray. There are \(s\) radii such that the matrix with rows
\[
 \left(\sum_{Q(v)=r^2}f_j(v)Z^v\right)_{j=1}^s
\]
has nonzero Laurent determinant over \(\mathbb Q\). Any algebraically independent unit tuple \(Z\) therefore separates even complex linear combinations.

## Why it works

Choose independent evaluation rows at \(v_i\). Successively replace each by \(w_i=n_i v_i\). The determinant as a polynomial in \(1/n_i\) is nonzero at one, so only finitely many choices fail. Require increasing radii and also exclude
\(Q(w_i+h)=Q(w_i)\)
for nonzero integer \(h\) with \(\|h\|_Q\le2\sum_{j<i}\|w_j\|_Q\). CHECKED. Each equality is affine in \(n_i\) with nonzero constant \(Q(h)\). In the coefficient of \(Z^{\sum w_i}\), alternative choices \(u_i\) on the same shells have \(\|u_s-w_s\|_Q\) within that forbidden radius by the triangle inequality. Thus \(u_s=w_s\), then descend. The coefficient is exactly the chosen determinant.

## Limits

Very large radii and tiny evaluated minors are allowed. A finite-order character can merge coefficients. CITED Lindemann–Weierstrass gives one unit tuple via exponentials of \(i\) times square roots of distinct primes.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED. No direct use for the untwisted trace. A finite winding ansatz could be tested with continuous auxiliary characters, but the SU(2) center alone supplies only signs and does not meet the independence hypothesis.
