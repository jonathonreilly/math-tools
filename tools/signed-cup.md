---
name: Distinguishing tensor categories by a signed cup parameter
does: Compute one signed scalar from a matrix to decide unitary monoidal equivalence among free orthogonal quantum groups.
use_when: Fusion multiplicities agree with SU(2) but a proposed transport uses duality or adjoints.
kind: rigidity
field: Compact quantum groups
status: proved
checked: Codex checked the parameter range, sign, uniqueness and the classical SU(2) endpoint
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/free-orthogonal-quantum-groups.html §§2–7, EQ 1.1–1.3, especially §§6–7
found: 2026-12-28
---

## Statement

PROVED. For $F\in GL_n(\mathbb C)$, $n\ge2$, with $F\bar F=cI$ for real $c$, let $O^+(F)$ have universal unitary generator matrix $u$ with $uF=F\bar u$ (entrywise adjoints on $u$) and coproduct $\Delta u_{ij}=\sum_k u_{ik}\otimes u_{kj}$. Set $\tau=\operatorname{Tr}(F^*F)/c$. Two such groups have unitarily monoidally equivalent finite-dimensional corepresentation categories exactly when their $\tau$ agree. The corresponding $SU_q(2)$ parameter is the unique real $0<|q|\le1$ solving $q+q^{-1}=-\tau$.

## Why it works

CITED. Full Temperley–Lieb intertwiner spaces and tensor-power generation extend a match of cups to an equivalence. Conversely the fundamental simple is distinguished by having exactly two simple constituents in its square, including the unit. Transport of the invariant cup preserves its normalized snake scalar.

CHECKED. Taking determinants gives $|\det F|^2=|c|^n$, so the arithmetic-geometric mean inequality on the squared singular values gives $|\tau|\ge n$. The two roots are reciprocal with sign opposite to $c$, coinciding at the endpoint. Scaling $F$ by a nonzero complex scalar preserves $\tau$.

## Limits

The fusion rules alone give the same answer for every $F$. For example $I_2$ and the real skew form $J$ with $J_{12}=1,J_{21}=-1$ and zero diagonal give opposite signs. I did not verify the universality and fullness arguments or recognition of arbitrary quantum groups.

## Tried on

- Yang–Mills mass gap (2026-12-28) · CHECKED. Failed as a way to move classical SU(2) to a larger fundamental dimension while keeping the unitary tensor data. Its invariant cup $J$ gives $\tau=-2$, forcing $n=2$ and equal singular values. Even a tensor equivalence would need a separate comparison of Wilson weights and traces.
