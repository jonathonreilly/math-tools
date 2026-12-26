---
name: Independent length control in decorated grids
does: Realize prescribed nearby contact lengths while keeping unintended contacts separated.
use_when: Logarithms of desired couplings prescribe length changes around lattice cycles.
kind: construction
field: Geometric Hamiltonian simulation
status: proved
checked: CHECKED here by the path stress equation and the two sloping spoke equations
source: [Family 275, §2, contact classification and bounded right inverse](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Continuum-Coulomb-hardness-with-binary-nuclear-charges-September-24-2026/Continuum-Coulomb-hardness-with-binary-nuclear-charges-September-24-2026.pdf) and [Family 275, §3, planar link lengths](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/QMA-hardness-of-continuum-Coulomb-energy-with-unit-nuclear-charges-September-24-2026/QMA-hardness-of-continuum-Coulomb-energy-with-unit-nuclear-charges-September-24-2026.pdf)
found: 2026-12-22
---

## Statement

PROVED. For any finite square-grid subgraph with each edge assigned either sign, orient edges in increasing coordinates. Two constructions apply.

1. In three dimensions use spacing 2. Write coordinates along an edge and in signed height (positive for horizontal edges, negative for vertical ones), keeping the other coordinate fixed. For a minus edge insert $A=(1,0),B=(1,1)$, for plus insert $A=(1/2,h),B=(3/2,h)$, $h=\sqrt3/2$. Unit contacts are $LA,AR,AB$ for minus, $LA,AB,BR$ for plus, and $B_eA_f$ between consecutive plus edges in line. Others are at least $\sqrt2$ apart. With $m$ total vertices any prescribed first changes $d_{ij}$ on **all** contacts have a linear solution $(p_j-p_i)\cdot(s_j-s_i)=d_{ij}$, $\max|s_i|\le6m\max|d|$.
2. In the plane use spacing 17. Put $A,B$ at $(8,0),(9,0)$ for plus or $(8.5,0),(8.5,1)$ for minus. Include $AB$. Use a nine-step path from $L$ to $A$. The second nine-step path ends at $R$ and starts at $B$ for plus or $A$ for minus. In increasing axial order use unit axial steps except steps 3,4,6,7 with forward components $3/4$ for span 8 or $7/8$ for span 8.5. Use positive transverse components on 3,4 and opposite ones on 6,7. Some universal $0<\epsilon<0.01$ allows arbitrary actual link lengths in $[1-\epsilon,1+\epsilon]$, original vertices fixed and nonlinks farther than 1.2.

## Why it works

CHECKED. In the first layout hold original heights at zero and accumulate axial changes separately on each straight minus run, using $B$'s height for $AB$. Accumulate axial changes independently on elevated plus paths, including the extra contacts. For either sloping spoke subtract half the axial change from the required length change and divide by $h$ to get the elevated end's signed height. Original row and column variables are disjoint. Each path costs at most $m$ increments, leaving room for height and combining coordinates in the stated bound.

In the second layout move $B$ for the central length. A fixed-end stress on a path would have identical vectors $a_j e_j$ at consecutive unit steps by equilibrium. The bend forces zero. Restrict to a right inverse of this differential. The remaining map is identity plus a term of derivative norm below $1/2$ on a small ball. Invert by contraction. Only two templates occur, with initial nonlinks at least 1.4 apart.

## Limits

The first construction is linearized and has extra contacts. The second spends more sites and gives no explicit optimal radius. A straight fixed-end chain fails the rank test. I did not recheck all inter-template distances or the computational precision analysis.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, no direct use seen. Wilson tori have fixed geometry. Varying their link lengths would change the proposed model.
