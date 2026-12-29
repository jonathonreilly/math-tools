---
name: Testing primitive insertions with a conjugate replica
does: A bilinear gluing calculus with one Hodge index can detect every remaining coefficient by a positive norm on the final target.
use_when: Transport only accepts scalar tests and special classes span a nondegenerate subspace with primitive middle complement.
kind: algebraic
field: Hodge theory and Gromov–Witten invariants
status: proved
checked: CHECKED by Codex for the inverse pairing, parity and an explicit skew-form example
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Virasoro-Constraints-for-Projective-Complete-Intersections-September-24-2026/build/sections/detection.tex#L1-L80 (§ Detection of primitive error tensors)
found: 2026-12-26
---

## Statement

**PROVED, linear algebra of detection.** On a smooth complex projective $n$-fold let $Q$ be integration of cup product. A rational Hodge substructure $B$ is spanned by accessible homogeneous real rational classes of type $(j,j)$, is nondegenerate for $Q$, and contains the cohomology outside the middle degree and the nonprimitive part there for one polarization. Put $J=B^\perp$. Allow finite linear combinations of diagrams using these classes, cup product, the full inverse pairing, arbitrary functions of the first Hodge index on its legs and real coefficient tensors.

For a multilinear even error rule built from such tensors with numerical coefficients, assume the conjugate rule is obtained by conjugating numbers and interchanging first and second Hodge indices, with any fixed bidegree shifts known. Assume the scalar tests may combine one constrained copy with a second ordinary copy expanded coefficient by coefficient, with the coefficients of the two copies extractable independently. If every such test vanishes for fixed classical inputs, including all choices from $B$, the error vanishes on arbitrary inputs. No bound on the number of primitive inputs is needed beyond finiteness at each test.

## Why it works

**PROVED.** Subtract the inverse pairing on $B$ from the full propagator to get $\Delta_J$. On $J^{p,q}$, $q=n-p$, so a second-index function can be implemented by a first-index function. On $B$ both indices are given. Thus the expanded second copy realizes $E^\#(z)=\overline{E(\bar z)}$ on any remaining primitive slots. Only the first copy needs to satisfy the error relation.

Let $s=(-1)^{n(n-1)/2}$ and $C=i^{p-q}$ on each type in $J$. Hodge–Riemann (**CITED**) makes $sQ(Cv,\bar w)$ positive Hermitian. Use $s(C\otimes1)\Delta_J$ to pair every slot with its conjugate copy. For $r$ primitive slots the error is zero if $nr$ is odd. Otherwise include the interleaving sign $(-1)^{nr(r-1)/2}$ in the scalar coefficient. The contraction is the ordinary sum of absolute squares in an orthonormal basis. The formal diagram can be transported even to auxiliary spaces where its coefficients no longer encode a positive form.

**CHECKED.** The matrix identity $C^\top Q C=Q$ gives $(sC^\top Q)^{-1}=sC Q^{-1}$. In degree one with $C=Q=\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)$ this is the identity. Two odd slots require one interleaving minus sign. Dropping conjugation would already miss the nonzero vector $(1,i)$ under the complex bilinear identity pairing.

## Limits

The available tests must include joint propagators between replicas. Independent one-slot averages will not detect all tensors. I did not check the virtual-cycle comparison that transports all of these diagrams. The coefficients use the final pairing inverse and carry no uniform conditioning bound.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, open.** Pair a boundary error with its conjugate after subtracting the accessible channels. Test the two orientations of three based SU(2) loops. All one- and two-letter generator traces agree, but the conjugate pair detects a nonzero sign mode. [The flipped-return test](orientation-return.md) quantifies this loss without requiring the flip to be a symmetry.
- **General Virasoro conjecture (2026-12-26), ARGUED, untested.** In a new degeneration first list the inaccessible bidegrees. If their second index is not determined by accessible grading operators, this construction cannot directly form the conjugate rule.
