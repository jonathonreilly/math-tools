---
name: Detect an exceptional component by two stabilizers
does: Force a nonzero determinant component through a twisted intertwiner without expanding its matrix.
use_when: A vector is fixed by the pointwise stabilizer of two spinors and moves under their ordered line stabilizer.
kind: algebraic
field: Spin representations and Hodge theory
status: proved
checked: CHECKED by Codex, invariant summands, degree-two normalization and recovery of the input.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Weil-classes-and-Hodge-classes-on-abelian-powers-October-6-2026/paper.pdf §§6.2, 6.4–6.6
found: 2026-12-26
---

## Statement

PROVED in this representation. Over a splitting field of characteristic zero let $\dim W=6$, $V=W\oplus W^*$, and $L=\{(g,t):g\in\mathrm{GL}(W),\ t^2=\det g\}$. Let $J=\{(g,1):g\in\mathrm{SL}(W)\}$. Write $R$ for the exterior action on $\wedge V$ induced by $g$ and its contragredient. Suppose $\phi$ is an injective linear intertwiner from an $L$-module to the action $e^cR(-)e^{-c}$, with exponentials acting by wedge multiplication and $c\in\wedge^2 V$. Let $T$ be fixed by $J$ but moved by $L$, with $\beta=\phi(T)$ even and scalar component $r\ne0$. Then
\[
 N(\beta)=e^{-\beta_{[2]}/r}\beta
\]
is $J$-fixed for $R$, and in exterior degree six has **nonzero** projection to $\det W\oplus\det W^*$. Brackets denote exterior degree.

## Why it works

PROVED. In the split spin model the action on $\wedge W$ is $t^{-1}\wedge g$. Its extreme lines have weights $t$ and $t^{-1}$. Their squares in a tensor product have different nontrivial weights, and mixed terms are fixed. The paper finds both squares with coefficient $(d+1)/(4d)$ for its positive parameter $d$.

CHECKED. For $B=e^{-c}\beta$ we have $N(B)=N(\beta)$. In bidegree $(i,j)$ the $J$-invariants are the intertwiners from $\wedge^jW$ to $\wedge^iW$. By exterior irreducibility these are the powers of the identity pairing $\theta=\sum e_a\wedge e^a$ on the diagonal, plus the two off-diagonal volumes at $(0,6),(6,0)$. In particular $B_{[2]}$ is $L$-fixed. If both volumes vanished in $N(B)$, that entire class would be $L$-fixed. So would $B=e^{B_{[2]}/r}N(B)$, contradicting injective intertwining.

## Limits

ARGUED. The input must move under the larger stabilizer after any quotient taken in constructing the map. A zero scalar term prevents this normalization. Nonvanishing gives no lower bound. I did not check the full geometric Clifford identity, its duality conventions or descent of the rational structure.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. For $\mathrm{SL}_2$ the two off-diagonal volumes already occur in degree two, so the discarded term can contain precisely the signal. The recovery proof fails.
- Hodge conjecture for Weil classes (2026-12-26). ARGUED. The character argument extends verbatim to $\dim W=2b>2$ with volumes in degree $2b$. Test the actual equivariant transform and the two input weights first. This supplies neither a sheaf nor a deformation theorem in higher dimension.
