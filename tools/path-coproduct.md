---
name: Propagating endpoint grades along composable arrows
does: Lift a graded coproduct to paths by inserting just the group actions needed to preserve shared vertices.
use_when: A coproduct acts locally but the output edges no longer concatenate after a label change.
kind: algebraic
field: Quantum groups and quiver representations
status: proved
checked: Codex checked shared-vertex agreement and the two triple expansions.
source: https://arxiv.org/pdf/2612.37571v1 §5.2, pp. 29–32, diagrams (5.34) and (5.37)–(5.41)
found: 2026-12-31
---

## Statement

PROVED construction, here restricted to a finite abelian group $\Gamma$ acting on a finite set $I$. An arrow $f=(x,h)$ runs from $x$ to $hx$ for $h\in\Gamma$. Let $A$ be a complex Hopf algebra graded by $\Gamma^2$, multiplication and every homogeneous coproduct summand multiplying degrees, unit of identity degree, counit supported there, antipode preserving degrees. Make a copy of each label $a$ at every input arrow. A label of degree $(l,r)$ changes the input endpoints to $lx,rhx$ and the arrow label to $rhl^{-1}$. Adjoin simultaneous shifts $[g]$ of both ends, conjugating a copied label to the same label at the shifted arrow. Vertical products are compositions, zero for mismatched arrows.

For every split $f=f_2 f_1$ and homogeneous summand $a_1\otimes a_2$ of $\Delta a$, of degrees $(l_i,r_i)$, put on consecutive arrows
$$[l_2]a_1\ \otimes\ a_2[r_1].$$
Composition acts rightmost first, with copies taken at the actual input. Sum over splits and summands. Split $[g]$ diagonally over all factorizations. This rule is coassociative on paths.

## Why it works

CHECKED. The common vertex $y$ is sent to $l_2r_1 y$ from either side. Both ways to divide into three give labels $[l_2l_3]a_1$, $[l_3]a_2[r_1]$, $a_3[r_1r_2]$ on the same triple factorizations by ordinary coassociativity and commutativity of the shifts. Thus each letter passes its right change forward and its left change backward.

## Limits

Finiteness avoids interpreting infinite factorization sums. I did not check the full antipode, braiding or deformation identities. The paper's deformed two-site symmetry does not by itself give symmetry of the physical chain at every length.

## Tried on

- Yang–Mills (2026-12-31). ARGUED, no direct use. The compensating shifts are abelian. A center-only construction gives no control over the nonabelian transfer spectrum.
