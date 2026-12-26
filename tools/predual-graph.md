---
name: Tilting a predual through the quotient map
does: Change which cosets are densely seen by a predual while keeping its dual isomorphic to the original space.
use_when: A family in the bidual quotient must become visible in evaluations and its coefficient map has a preadjoint on the dual side.
kind: construction
field: Banach space theory
status: proved
checked: Codex checked the strengthening by hand and its graph coordinate in Lean (graphCoordinate).
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Relative-independence-of-the-separable-quotient-problem-September-23-2026/paper.pdf §9.1–9.3, perturbation, path cosets and obstruction
found: 2026-12-26
---

## Statement

PROVED. Let E be Banach, $J:E\to E^{**}$ canonical, $Y\subset E^*$ closed with evaluation $E\to Y^*$ an onto isometry. Set $W=E^*/Y$, Q the quotient. For a bounded linear $B:E^*\to W$ assume
$$
 \|B\|\le 1/10,\qquad B^*W^*\subset J E,\qquad B(E^*)\subset V=\overline{B(Y)} .
$$
Then $X=\ker(Q-B)$ is closed, restriction $E\to X^*$ is an isomorphism and $\overline{B(X)}=V$. Since $Qx=Bx$ on X, this makes prescribed quotient classes accessible by evaluation. CH enters the paper's assignment of path labels, independent of this lemma.

## Why it works

PROVED. Write $L=Q-B$. Iterating Q-lifts of successive errors gives L-lifts of norm cost $C=1.1/(1-1.1\|B\|)$, so $C\|B\|<1$. Then $X^\perp=L^*W^*$ is a graph over $Y^\perp$ complementary to $JE$. With $G=\overline{B(X)}$, $A(Ly)=By+G$ is well-defined into $V/G$, of norm ≤ $C\|B\|$. Its restriction to V is the negative quotient by density from $L|_Y=-B|_Y$. A nonzero quotient would have norm one.

CHECKED by hand (strengthening, beyond the manuscript). Both the smallness and range assumptions can be dropped. Restriction to Y followed by the inverse evaluation and J gives a projection P of norm at most one onto $JE$ with kernel $Y^\perp$. For every $w\in W^*$,
$$
 (I-P)L^*w=Q^*w,\qquad
 \|w\|=\|Q^*w\|\le2\|L^*w\|.
$$
Hence L is onto by the adjoint lower bound (Hahn–Banach and successive residual halving as in [evaluation-quotient](evaluation-quotient.md)). In particular $X^\perp=L^*W^*$ exactly. The projection $I-P$ on that graph is bijective onto $Y^\perp=Q^*W^*$, so $JE$ is a closed complement.

For $x^*\in X^*$ choose a norm-preserving Hahn–Banach extension $d\in E^{**}$. Solve $Q^*w=(I-P)d$. Then $d-L^*w=Pd+B^*w\in JE$ represents $x^*$ uniquely in that complement, with norm at most $(1+2\|B\|)\|x^*\|$. The [Lean calculation](../work/openai/b32/Checks.lean) checks the coordinate identity for this decomposition with $s=(Q^*)^{-1}(I-P)$. If w annihilates $B(X)$, then $B^*w\in X^\perp\cap JE=0$. If w annihilates $B(Y)$, then $B^*w\in Y^\perp\cap JE=0$ as well. Thus both closures equal $\overline{B(E^*)}$ by separation.

## Limits

The dual identification is boundedly invertible. Isometry is not asserted. The adjoint range is essential to this argument. For $B=Q$ and nonzero W the lower bound fails. I have not verified the entire transfinite construction providing the application.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) · No direct application. Changing a predual does not preserve the specified positive state, field correlations or dynamics. An isomorphism alone would not transfer a physical gap.
