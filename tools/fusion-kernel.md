---
name: Joint-kernel test for multiplicative fusion
does: Recover the two constituent moment derivatives from the fused derivative and contractions with the original action.
use_when: Multiplying group-valued constraints hides opposite infinitesimal variations.
kind: local-to-global
field: Quasi-Hamiltonian geometry
status: proved
checked: CHECKED by Codex by testing the corrected form against the first action, including the residual estimate. Global reduction was not replayed.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/amm-quasi-hamiltonian.html §§2, 4, AI 2.4–5 and AI 2.10–12
found: 2026-12-28
---

## Statement

**PROVED** AI 2.11–12, restricted to two factors. Let \(G\) be a finite-dimensional Lie group with a positive definite Ad-invariant inner product. Take a smooth \(G\times G\)-manifold with equivariant moment maps \(f,h\) (each conjugated by its own factor) and invariant two-form \(\sigma\). Write \(\theta=g^{-1}dg,\ \bar\theta=dg\,g^{-1}\), and normalize \(\chi_e(X,Y,Z)=\langle X,[Y,Z]\rangle/2\) for the bi-invariant Cartan form. Assume
\[
d\sigma=-f^*\chi-h^*\chi,\qquad
\iota_{\xi_i}\sigma=\tfrac12\langle f_i^*(\theta+\bar\theta),\xi\rangle,
\quad (f_1,f_2)=(f,h),
\]
where \(\xi_i\) generates the positive exponential action of factor \(i\). Assume \(\ker\sigma\cap\ker df\cap\ker dh=0\) pointwise. Set \(\alpha=f^*\theta,\ b=h^*\bar\theta\) and
\[
\omega=\sigma+\tfrac12\langle\alpha\wedge b\rangle .
\]
The pairing alternates the two evaluations by subtraction. Then the diagonal action with \(fh,\omega\) satisfies the same one-factor axioms and \(\ker\omega\cap\ker d(fh)=0\). **CITED** AI 2.10 equates the joint test to the usual minimal degeneracy condition under the other axioms.

## Why it works

**CHECKED**. Write \(A=\mathrm{Ad}_f\), \(u=\alpha(v)\), \(w=u+b(v)\). The product derivative in right coordinates is \(Aw\). Use the **old** first generator \(\xi_1\) as a test vector even after diagonal restriction. Since \(\alpha(\xi_1)=(A^{-1}-I)\xi\) and \(b(\xi_1)=0\),
\[
\omega(v,\xi_1)=-\langle u+(A-I)w/2,\xi\rangle.
\]
Hence \(\|u\|\le\|\omega(v,(\cdot)_1)\|_*+\|w\|\) by orthogonality. When both tests vanish, \(u=b(v)=0\), then \(\sigma(v,\cdot)=0\) and the original joint test finishes. For the diagonal generator add the second contraction, giving \(\langle (A+\mathrm{Ad}_{h}^{-1})w,\xi\rangle/2\) in generator-first order. **CITED** AI 2.4 gives the derivative of the correction as \(f^*\chi+h^*\chi-(fh)^*\chi\).

## Limits

The estimate measures contractions on Lie algebra unit vectors. Their images in the tangent space may be large. Keeping only diagonal generators loses the test. No lower bound on a probability density, no free action and no regular level follow.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28).** On two adjacent holonomy blocks test whether differentiating the exact seam weight supplies the separate first-action contraction. If only the product is measured, \(u=-b(v)\ne0\) survives. That reduced test fails even on a torus. The required two-form and a uniform coercive estimate for Wilson data are open.
