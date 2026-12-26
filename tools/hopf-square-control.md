---
name: Simultaneous control by squares of Hopf generators
does: Generate arbitrary determinant-one real actions on a finite list of harmonic degrees using the same sequence of complex structures.
use_when: A common family of symmetric generators acts on many inequivalent angular blocks and independent controls seem unavailable.
kind: algebraic
field: Representation theory and Riemannian geometry
status: proved
checked: CHECKED by Codex by deriving the shift separation, split coefficient and degree separation.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-integer-degree-harmonic-dimension-comparison-September-25-2026/paper.pdf §4, control and finite word (algebra.tex, lines 19 and 428)
found: 2026-12-22
---

## Statement

PROVED. Let $s\ge4$ and $L\ge2$ be integers. Let $V_l$ be the real degree-$l$ spherical harmonics on $S^{2s-1}$, $N_l=\dim V_l$, $2\le l\le L$. Fix $\kappa_l>0$. For every orthogonal complex structure $J$ on $\mathbb R^{2s}$ write $D_J f(x)=df_x(Jx)$ and
$$
 X_J=\left(\kappa_l\left(D_J^2|_{V_l}
 -\frac{\operatorname{tr}(D_J^2|_{V_l})}{N_l} I\right)\right)_l .
$$
These tuples generate $\bigoplus_l\mathfrak{sl}(V_l)$ as a real Lie algebra. Every target in $\prod_l SL(V_l)$ is a finite product of $\exp(c_r(h)X_{J_r})$ at $h=0$ with smooth real times depending on $\sum_l(N_l^2-1)$ real variables and invertible differential there.

## Why it works

Average over both orientation classes of signed coordinate rotations. Weighting by $\sigma_i\sigma_j$ extracts $-2\nu_i\nu_j$ on torus weight $\nu$, modulo scalars. In a Fourier component shifting by $\delta$, commute with these diagonals. CHECKED. Two indistinguishable sources differ by $v$ with $v_i\delta_j+v_j\delta_i=0$ for all $i\ne j$. Three nonzero coordinates force all ratios $v_i/\delta_i$ there to vanish, then all remaining entries. Polynomial interpolation isolates the whole block.

Weights of $\ell^1$ norm $l$ have one monomial. Split two copies of one signed coordinate into two other coordinates. For $JX_i=X_j$, $JY_i=X_k$, $JY_j=Y_k$ on real coordinate pairs, $D_J(x_i+i\epsilon y_i)=-x_j-i\epsilon x_k$. CHECKED. The two orders of differentiation give split coefficient $i\epsilon a(a-1)/2$ for exponent $a$. Brackets along a simple split/merge path join opposite extreme weights and give an isotropic rank-one symmetric matrix. Rotating and bracketing these gives the skew matrices and all traceless symmetric matrices after complexification. Distinct increasing dimensions preclude diagonal identifications of simple factors. Conjugates of generators spanning the algebra give local word coordinates.

## Limits

Both signs of time are allowed. Degree one is excluded because $J^2=-I$. No uniform word length or bounded condition number is claimed. I did not replay the full angular-to-metric construction or the optional integer selection computation.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, failed for a direct one-link identification. The SU(2) group manifold is $S^3$, hence $s=2$. Also the Wilson weight does not offer independently signed pulse times.
