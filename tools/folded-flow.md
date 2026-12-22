---
name: Two-copy flow cancellation in a twist Hessian
does: Lower bound a response by designing a mixed derivative whose unwanted currents cancel.
use_when: Folded channels admit opposite auxiliary phases and a positive response form.
kind: bound
field: Mathematical physics
status: proved
checked: none
source: Hexagon 2612.05908v1 [D'Ambrosio, Theorems 1–2 and Proposition 3.1](https://hexagonmath.org/pdf/2612.05908v1#page=5) Hexagon 2612.05908v1 [Table 1 and the paragraph below](https://hexagonmath.org/pdf/2612.05908v1#page=12) [2026-12-22 L145–157](../reports/arxiv-scan-2026-12-22-astra63.md#L145-L157)
found: 2026-12-22
---

## Statement

Let $Q$ be a PSD free-energy Hessian with $Q(A,A)=\Upsilon(A)$, $Q(B,B)\le D_B$. On a finite graph let antisymmetric flows $I_u$ have zero divergence. If $Q(A,B)=\sqrt2\sum_{u,xy} A_{xy}I_u(x,y)+\sum_{u,xy}I_u(x,y)(F_u(y)-F_u(x))$ using the same edge convention, then $\Upsilon(A)D_B\ge2(\sum A_{xy}I_u(x,y))^2$.

## Why it works

Sum the gradient term by parts, then use Cauchy–Schwarz in $Q$. The Bose–Hubbard construction puts equal physical and opposite auxiliary phases on two channels, evaluating the occupation-dependent twist at transition midpoints. The auxiliary price includes inverse correlations at both endpoints.

## Limits

A nonzero circulation prevents universal cancellation. The report distinguishes the source's formalized pieces from the flow and stiffness conclusions.

## Tried on

- Yang–Mills mass gap (2026-12-22): Open. An adjoint axis carried around a noncommuting plaquette need not return unchanged. Test this before optimizing any flow. Stiffness has the wrong direction for a purity-loss upper bound.
