---
name: Remove complex phases from weighted five-step walks
does: Reduces a signed sum over closed walks on three states to a real negative triangle with simplex parameters.
use_when: A trace expansion has nonnegative coefficients depending only on visit counts but individual cycle products can be negative.
kind: algebraic
field: Matrix inequalities
status: proved
checked: CHECKED by Codex for the multiplicity types, sign of the extra terms and determinant substitution. The 42 chart certificates were not replayed.
source: https://doi.org/10.5281/zenodo.25652680 §§3.1–3.3 pp. 5–7 Lemma 3.1 and Proposition 3.2
found: 2026-12-26
---

## Statement

PROVED. For a Hermitian positive semidefinite \(3\times3\) matrix \(B\), let
\[
F(B)=\tfrac15\sum_{i_1,\ldots,i_5=1}^3
w_{\alpha(i)}\Re\prod_{j=1}^5 B_{i_j i_{j+1}},\qquad i_6=i_1,
\]
where \(\alpha\) records visit counts, \(w_\alpha\ge0\), and monochromatic weights are zero. Write \(x,y,z\) for the diagonal, \(p,q,r\) for the squared magnitudes opposite those vertices, \(t=\Re(B_{12}B_{23}B_{31})\). If \(t\ge0\), \(F(B)\ge0\). Otherwise let
\[
a=-t/p,\quad b=-t/q,\quad c=-t/r,\quad L=pqr/t^2.
\]
Let \(B_0\) have the same diagonal, and real entries \(-\sqrt{bc},-\sqrt{ac},-\sqrt{ab}\) opposite the respective vertices. Then \(B_0\succeq0\) and \(F(B)\ge L F(B_0)\). This comparison alone need not imply nonnegativity.

## Why it works

CHECKED. \(L\ge1\), and \((p,q,r,t)=L(bc,ac,ab,-abc)\). The principal minors imply \(bc\le yz\) and its cyclic variants, and \(xbc+yac+zab+2abc\le xyz\). These are precisely the required inequalities for \(B_0\).

Group words by cyclic order. With five positions, each nonconstant orbit has size five. Up to relabeling the four visit types and their contributions before weighting are
\[
(0,1,4):z^3p,\quad (0,2,3):zp(zy+p),\quad
(1,1,3):2z(pq+zt),\quad (1,2,2):p(yq+zr)+2(yz+p)t.
\]
For the last type fix the singleton first. Of the six residual words, two group equal letters, two alternate, and two put the same letter at both ends. These give \(2yzt,2pt,p(yq+zr)\), respectively. Each expression is linear or quadratic in the scaled variables. The only potentially negative quadratic coefficient after substitution is \(abc(yc+zb-2bc)\), nonnegative by \(yz\ge bc\) and AM–GM. Subtracting \(L F(B_0)\) leaves \(L(L-1)\) times a nonnegative sum.

PROVED further reduction. Set \(X=x+a,Y=y+b,Z=z+c\), \(s=a/X,\tau=b/Y,u=c/Z\). The determinant inequality says \(v=1-s-\tau-u\ge0\). Absorb \(X,Y,Z\) into the weights according to visit counts. Substitute diagonal \((\tau+u+v,s+u+v,s+\tau+v)\) and invariants \((\tau u,su,s\tau,-s\tau u)\). In the resulting homogeneous quintic it suffices to certify the six coefficients with all of \(s,\tau,u\) present and no \(v\). The paper expresses the four mixed interior coefficients as positive combinations of those six.

## Limits

At six steps two turns around the triangle can retain a new phase term. Four states admit independent cycles. Weights that distinguish cyclic orders of the same counts break the comparison.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, untested. In a short spin expansion first look for an exact three-channel positive Gram block, then compare the weights of the six words of type (1,2,2). Even one order-dependent coefficient blocks this use. No bound on large representations follows.
- Refined Bessis–Moussa–Villani word inequalities (2026-12-26), CITED, worked for three states and five marked positions. At length six check the twice-wound word before generalizing.
