---
name: Computing a gluing rank by eliminating bigons
does: Convert two decorated torus invariants into a weighted crossing count when opposite curves have no common free homotopy class.
use_when: The pieces have torus boundary and one can move the curves before computing the pairing.
kind: counting
field: Bordered Floer homology
status: proved
checked: CHECKED by Codex. Derived the zero-differential formula, the multiplicity rule and the straight-slope determinant case.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/immersed-curves-hrw.html — §§2–3, Theorem HI 2.8, §§5–7, HI 2.45–46 and 2.54–61
found: 2026-12-28
---

## Statement

PROVED in outline with CITED geometric pairing. Take compact connected oriented smooth 3-manifolds with boundary tori parametrized by $\varphi_i:\mathbb R^2/\mathbb Z^2\to\partial M_i$. Glue to form a Hausdorff $Y$ by $\varphi_2(w)\sim\varphi_1(H(\mathrm{sw}(w)))$, with coordinate swap $\mathrm{sw}$ and $H$ a plane homeomorphism fixing zero, equivariant for an integral lattice change of determinant one. Input their reduced immersed-curve representatives for the bordered type D invariants over $\mathbb F_2$. These are finite families of noncontractible primitive immersed loops in the torus punctured at zero, tightened to minimal self-intersections, each carrying an invertible monodromy of positive rank. Combine parallel copies by direct sum after inverting monodromy on reversed copies.

Transport the **second** family by $w\mapsto H(\mathrm{sw}(-w))$. If no cross-pair is freely homotopic up to reversal in the punctured torus, one can choose tight transverse positions with no cross-pair cobounding an immersed annulus and no immersed bigons avoiding the puncture. In any such position,
$$\dim\widehat{HF}(Y;\mathbb F_2)=\sum_{i,j}r_i s_j\,N_{ij},$$
where ranks are $r_i,s_j$ and $N_{ij}$ counts crossing **parameter pairs**.

## Why it works

CITED. Boundary changes act on the words carrying the local systems. Gluing becomes a morphism complex, compared to a bigon complex by lifting curves. CHECKED. Each crossing contributes the tensor of the two fibers and the only differential terms are transports over bigons. With none, dimensions add. For two translated straight primitive slopes $a,b$ with nonzero determinant, the intersection equations on the parameter torus have $|\det(a,b)|$ solutions by lattice index. Two distinct lines upstairs meet at most once, excluding bigons.

## Limits

Coincident free classes require the actual differential and monodromies. Matching homology slopes alone does not classify immersed loops. I did not check the type D classification, the pairing theorem or the existence of the required positions.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No direct use seen. This counts ungraded homology in characteristic two and cannot bound a positive weighted trace.
