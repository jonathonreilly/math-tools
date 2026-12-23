---
name: Spherical lifts from one vanishing cap product
does: Kill a connecting homomorphism by lifting a primitive homology class through a tower of odd rational spheres.
use_when: All but one cap obstruction lie in the connectivity range of the fiber.
kind: local-to-global
field: Rational homotopy theory
status: proved
checked: Codex checked the degree inequalities, cap kernels and repeated-part bookkeeping.
source: Hexagon 2612.05907v1 [§2, Lemmas 2.1–2.2 and §3, pp. 2–3, 6–7](https://hexagonmath.org/pdf/2612.05907v1#page=2)
found: 2026-12-22
---

## Statement

PROVED in the rationalized comparison fibration. CHECKED formulation. Let $A\to X\overset{\rho}\to B$ be a fibration of simply connected rational spaces of CW type and finite rational type with $B=\prod_{i=1}^n K(\mathbb Q,4i)$, $A$ $q$-connected, $q\ge2$. Denote the polynomial generators by $p_i$. Take $2\le j\le n$, $d=4j$, $q+1<d\le2q$ and $d-8\le q$. Suppose $z\in H_d(X;\mathbb Q)$ projects to the class dual to $p_j$ and zero on decomposables, with $\rho^*p_1\frown z=0$. Then $\pi_d B\to\pi_{d-1}A$ is zero.

## Why it works

Take successive homotopy fibers of coordinates $1,\ldots,j-1$ on base and total space. At step $i$ the auxiliary fiber $K(\mathbb Q,4i-1)$ has only two rational homology rows. The only differential out of the bottom row is cap with $p_i$ by naturality from the path fibration. Thus the edge image equals its kernel. Lift once by hypothesis. For $i\ge2$ the cap projects to zero by decomposability, and its degree $d-4i\le q$ makes projection injective. Now the total space is $q$-connected. CITED rational Hurewicz through $2q$ makes the lift spherical, and its projection generates $\pi_d B$.

The paper builds $z$ by averaging projective cycles over injective placements of coordinate planes and spare axes. Cutting a part by a squared hyperplane lowers that part by one. Constant extension counts preserve the uniform average after a cut. Equal parts count separately, so cancellation downstairs survives upstairs.

## Limits

Rational coefficients matter. For $q=12,d=20$ the second cap hits degree 12 exactly. Above the range a class invisible downstairs may survive. I did not verify the construction of all comparison paths for the Haefliger spaces.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, no direct use. Rational lifting gives no metric bound on a transfer operator.
- **Hurder–Vogt frame orbit problem (2026-12-22)** PROVED in the paper at codimensions 10 and 12. At 14 the top $d=24$ gives $d-8=16>14$, so another cap needs control.
