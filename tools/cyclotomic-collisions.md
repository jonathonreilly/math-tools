---
name: Bounding trace collisions by finite residue multiplicities
does: Certifies upper bounds on simultaneous algebraic collisions by mapping cleared differences to small residue bins.
use_when: A common unknown scale occurs in many weighted differences of roots of unity.
kind: computation-to-proof
field: Discrete geometry and algebraic number theory
status: proved
checked: CHECKED by Codex — Lean 4.36.0 kernel for four finite residue profiles by enumeration and cyclic convolution, hand check of their interpretation
source: https://github.com/Javilop/erdos-660-circles/blob/143deaf84b80241342ff0beb0306a9406a2513fe/paper.pdf §§8–9 pp. 8–11, Tables 0–3
found: 2026-12-26
---

## Statement

PROVED in the paper. Write $t_i=\zeta^i+\zeta^{-i}$ for $\zeta=e^{2\pi i/60}$, $0\le i\le30$. Write $U=\{0,\ldots,30\}$, $A,B$ its even and odd parts, $C,D$ its classes 0 and 2 modulo four. For a list of levels $I_0,\ldots,I_{l-1}$ count tuples $k<j<l$, $k\ge0$, $i\in I_j,h\in I_k,i\ne h$ with $(t_i-t_h)/(j^2-k^2)=x$ for the **same** real $x$. Maximum counts are bounded by 6, 5, 3, 2 respectively for $(U,U),(A,B,A,B),(C,D,C,D),(A,B)$.

## Why it works

All positive weights divide 360. Reduce $360(t_i-t_h)/(j^2-k^2)$ modulo 4021 by sending $\zeta$ to 259. Equality can merge bins and never splits an exact class. It suffices that $\Phi_{60}(259)=0$ in this ring. No assumption on reduction of $x$ is needed. For the earlier order reduction, eliminate the scale from two collisions to obtain a rational relation of at most eight roots. CITED Mann's theorem isolates cosets of $\mu_{210}$. The paper handles the residual seventh-root case separately.

CHECKED. The four triples (number of entries, occupied residues, maximum occupancy) are $(930,428,6),(1410,1030,5),(368,254,3),(240,236,2)$. Local Lean files [Collision](../work/2026-12-23/b01/Collision.lean) and [Convolution](../work/2026-12-23/b01/Convolution.lean) check the encoded arithmetic. [Reduction](../work/2026-12-23/b01/Reduction.lean) checks the polynomial congruence, period 60, coprimality and divisibility of the weights. First sum one power of 4096 per residue. Independently generate traces by $t_{i+1}=t_1t_i-t_{i-1}$ and multiply residue polynomials at base 2048 modulo $2048^{4021}-1$ for each pair of levels, reversing one exponent. Omit bin zero. Distinct traces and invertible weights bound each bin by $6\cdot31$, so neither convolution nor addition carries. For base $B$ add $B/2-1-t$ to each digit, mask the high bits, double and reduce modulo $B-1$ to count entries above $t$. For the second calculation reduction of the packed integer modulo 2047 gives the sum of the digits since the base is 1 modulo 2047 and the sum is below 2047. The number of occupied bins is at most 1410.

## Limits

The bit interpretation is by hand. The kernel checks encoded equalities. An upper bound does not reconstruct the maximizing algebraic pairs. I did not audit all incidence estimates or the equality classification of polyhedra.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen for a continuous Wilson spectrum without an exact finite list of angles. 
- Erdős 660 (2026-12-26) · PROVED restricted application. For more levels, first ensure all squared-gap differences are units in the reduction ring. Colliding residues alone never establish equality.
