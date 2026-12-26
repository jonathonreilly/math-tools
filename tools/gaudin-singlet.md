---
name: Detect a singlet from a missing Laurent coefficient
does: Force a trivial diagonal summand from faster than quadratic decay of a Gaudin character.
use_when: Regularity at infinity is available for scalar spectral data but simultaneous eigenvectors are hard to construct.
kind: rigidity
field: Representation theory
status: proved
checked: Codex checked the coefficient argument by the minimal polynomial, including nonsemisimple character algebras.
source: https://arxiv.org/pdf/2612.41182v1, Appendix E, steps 4–5, pp. 88–89, (E.15)–(E.21)
found: 2026-12-26
---

## Statement

PROVED for three sites, in the following algebraic form. Let \(\mathfrak k\) be a complex simple Lie algebra with invariant form normalized by long roots of squared length two. Let \(V=V_1\otimes V_2\otimes V_3\) be a tensor product of finite-dimensional irreducibles and \(W\subset V\) its diagonal highest-vector space (annihilated by all positive root operators). For dual bases \(X_b,X^b\) and distinct finite \(z_a\) set
\[
S(y)=\sum_b\left(\sum_a X_b^{(a)}/(y-z_a)\right)
                 \left(\sum_a (X^b)^{(a)}/(y-z_a)\right).
\]
Suppose a unital subalgebra of \(\mathrm{End}(W)\) containing all regular evaluations of \(S\) has a unital complex character \(\chi\) with \(\chi(S(y))=o(y^{-2})\) at infinity. Then \(V\) has a nonzero diagonal invariant. For \(V_3=V_p^*\) this means \(V_p\) occurs in \(V_1\otimes V_2\).

## Why it works

Clear denominators by \(D=\prod_a(y-z_a)^2\). Interpolate \(DS\) at five ordinary points. Its leading degree-four coefficient is the diagonal Casimir, hence belongs to the image algebra and evaluates to zero. CHECKED if it were invertible on \(W\), its minimal polynomial would have nonzero constant term, impossible after applying the character. CITED complete reducibility and the Casimir eigenvalue \((\lambda,\lambda+2\rho)\) select only highest weight zero. The paper moves the three poles to finite points by a Möbius change. A weight-two coefficient regular at the new infinity then decays as \(O(y^{-4})\).

## Limits

The character must factor through the actual image. A character on a larger abstract algebra need not respect the representation kernel. I did not verify the BRST construction, formal monodromy relations or the CITED oper-to-character theorem [61].

## Tried on

- Yang–Mills (2026-12-26) ARGUED, failed as a gap test. Gauss invariance already makes the total color Casimir vanish on physical states including excitations. Try a nonconstant traced Wilson loop. It is already a singlet.
