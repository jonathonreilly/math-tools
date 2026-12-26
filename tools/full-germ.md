---
name: Diagonalizing intertwiners by full stabilizer orbits
does: Compute bounded intertwiners and summands after grouping graph cosets that define the same virtual isomorphism.
use_when: Finite-dimensional fibres are permuted projectively and off-diagonal orbits may be infinite.
kind: rigidity
field: Von Neumann correspondences
status: proved
checked: CHECKED here by the centralizer argument, column summability and cancellation of matching cocycles
source: [Family 286, §3, full stabilizers and intertwiner formula](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-arithmetic-category-and-stable-recovery-of-lattice-factors-September-23-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED. Let $\Gamma,\Lambda$ be countably infinite ICC groups (each nonidentity conjugacy class infinite). A germ $d$ is an isomorphism of finite-index subgroups modulo agreement on a common finite-index subgroup. Let $D=\Gamma\times\Lambda$ act by $(g,h)d=\operatorname{Ad}(h)d\operatorname{Ad}(g^{-1})$. Choose finitely many distinct orbits with representatives $d$ and stabilizers $C_d$. Take two Hilbert direct sums over these orbits of finite-dimensional fibres, with projective unitary actions transporting fibres by this action with the **same** scalar multiplier on $D$. Zero fibres on entire orbits are allowed.
Restriction gives an isometric identification of bounded intertwiners with the direct sum of the $C_d$-intertwiners of representative fibres, using maximum norm. Composition and adjoint are fibrewise. Projections classify invariant closed summands.

## Why it works

CHECKED. Inner conjugations inject into germs since centralizing a finite-index subgroup forces finite conjugacy class. Thus $C_d$ projects injectively to both groups. It contains the graph of any representative at finite index. If another germ has finite $C_d$ orbit, a finite-index stabilizer gives equality of the conjugated inner germs on a common finite-index domain, hence equality of the germs. For a block column of a bounded intertwiner,
$\sum_y\|T_{yx}\|_{\rm HS}^2\le\dim V_x\|T\|^2$.
The block norm is constant along stabilizer orbits, so only $y=x$ survives. Transport a representative block by the two actions. Stabilizer equivariance and matching multipliers make this independent of transport choice.

## Limits

Group the fibres of a smaller presenting graph over the full germ first. Finite nontrivial orbits there could otherwise allow mixing. For an abelian group inner germs do not separate elements. CITED by this companion is the much stronger arithmetic exhaustion theorem. I did not verify its global hypotheses or the entire fusion calculus.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, no direct use seen. Finite volume symmetries have finite orbits, so this summability argument does not suppress Wilson transfer multiplicities.
