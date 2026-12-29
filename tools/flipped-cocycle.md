---
name: Killing a coproduct obstruction by a twisted flip
does: Lift an invariant-modulo-boundaries Yangian two-cocycle to a symmetry-preserving coefficient.
use_when: A filtered recursion leaves an antisymmetric degree-two obstruction and a primitive ambiguity.
kind: algebraic
field: Quantum groups
status: proved
checked: CHECKED by Codex the homogeneous diagonal formula and why the Casimir symbols lose their skew part.
source: https://arxiv.org/abs/2612.39944 §§2.1, 4.1–4.2 Lemmas 4.1–4.4 and Theorem 4.5
found: 2026-12-26
---

## Statement

PROVED for the paper’s choice of \(\gamma\) in Lemma 4.1(ii). CHECKED the same cocycle argument under the following symmetry hypotheses. Let \(Y=Y(\mathfrak g)\) be the Yangian of a complex simple Lie algebra in the source's normalization, \(I=\ker\varepsilon,\ \partial A=\Delta A-A\otimes1-1\otimes A\). Take a nonidentity involution \(\theta\), fixed algebra \(\mathfrak k\), and an involutive automorphism \(\gamma\) commuting with \(\theta\) (identity allowed). Extend it to the Yangian and let \(\Phi=\widetilde S\gamma\), where the centered antipode is the involutive anti-automorphism negating \(x,J(x)\) and reversing coproduct. Put \(\vartheta T=(\Phi\otimes\Phi)T_{21}\).

If \(T\in I\otimes I\) satisfies \((\partial\otimes1)T=(1\otimes\partial)T,\ \vartheta T=T\) and \([\Delta x,T]\in\partial I\) for every \(x\in\mathfrak g\), then \(T=\partial A\) with \(A\in I\). If \([\Delta\mathfrak k,T]=0\), choose \([\mathfrak k,A]=0,\ \Phi A=A\).

## Why it works

Use local semisimplicity. The nontrivial isotypic part has invariant class in a quotient with no invariants, so it is exact. For the invariant part, CITED loop PBW gives the graded coalgebra \(U(\mathfrak g[t])\), identified by symmetrization with a polynomial coalgebra. The additive cocycle identity implies the skew difference is biadditive, thus of degree two. Invariant quadratic symbols are sums \(c_{ab}\Omega(t^a\otimes t^b)\) using the Casimir. CHECKED. On primitive symbols \(\Phi\) acts by \(-\gamma\), whose two signs cancel and whose tensor square fixes \(\Omega\). Flip invariance gives \(c_{ab}=c_{ba}\). For a symmetric homogeneous cocycle \(P\) of total degree \(n\ge2\), the central extension with law \((a,x)+(b,y)=(a+b+P(x,y),x+y)\) is commutative. Doubling a sum gives
\[
 P(x+y,x+y)-P(x,x)-P(y,y)=(2^n-2)P(x,y).
\]
Lift the diagonal divided by \(2^n-2\), average back to the symmetries and descend in loop degree.

## Limits

The skew part can survive with other invariant tensors. To solve the additional intertwining equation the source uses a specific \(\gamma\) reversing the boundary parameter, CITED identification of primitives with \(\mathfrak g\), and Lemma 4.1 to realize the remaining defect as \([z,\cdot]\) with \(z\in Z(\mathfrak k)\). No check of the full reflection or crossing equations.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No direct application. A formal filtered lift gives no norm control on the Wilson transfer operator.
