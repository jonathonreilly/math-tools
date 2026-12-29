---
name: Splitting along a tangent line by isotropic reduction
does: Determine a rank-two quotient on a line from isotropy and a single degree.
use_when: A rank-three family of directions on a six-quadric is tangent to lines.
kind: rigidity
field: Projective geometry
status: proved
checked: CHECKED by Codex using the two rulings of a split four-dimensional quadratic space
source: https://arxiv.org/pdf/2612.40882 Proposition 2.11, pp. 16–17 following Lemma 2.10
found: 2026-12-26
---

## Statement

PROVED in the final case of the proposition. Let $Q^6\subset\mathbf P(V)$ be a smooth complex quadric with $\dim V=8$, and $\ell=\mathbf P(B)\subset Q$ a line. Suppose $D\subset T_Q|_\ell$ is a rank-three subbundle of degree two containing $T_\ell$, with $D(-1)$ totally isotropic under $T_Q(-1)=L^\perp/L$ for $L=\mathcal O_Q(-1)$. Then $D/T_\ell\simeq\mathcal O_\ell^{\oplus2}$ and $(D/T_\ell)\otimes\Omega^1_\ell\simeq\mathcal O_\ell(-2)^{\oplus2}$.

## Why it works

CHECKED. Lift $D(-1)$ to $W$ inside $L^\perp$. Its rank is four and degree $-1+2-3=-2$. Tangency means $B\otimes\mathcal O_\ell\subset W$. The quotient is $(D/T_\ell)(-1)$ and is a maximal isotropic plane family inside the fixed four-space $B^\perp/B$. In the determinant model of this four-space each ruling consists of matrices with fixed image line or fixed kernel line. On either parameter line the tautological plane is $\mathcal O(-1)^{\oplus2}$. The degree forces a degree-one classifying map. Untwist.

## Limits

ARGUED. Pointwise isotropy as a subbundle is needed. A generically injective sheaf alone can have torsion in its quotient. I did not check the preceding classification of the ambient quadric.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · No use seen. The argument could test line distributions in the Campana–Peternell conjecture on Fano varieties with nef tangent bundle.
