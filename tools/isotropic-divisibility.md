---
name: Exclude a K3 fixed component by an isotropic divisibility witness
does: Produce primitive movable classes of prescribed genus with a marked intersection number.
use_when: An isotropic direction pairs only in large multiples but pairs minimally with the desired polarization.
kind: construction
field: K3 surfaces
status: proved
checked: Codex rederived the divisibility contradiction and generalized the lattice arithmetic from 13 to any integer above one. K3 classification inputs cited.
source: https://arxiv.org/pdf/2612.35660v1 §7 Proposition 7.3 pp. 25–26
found: 2026-12-26
---

## Statement

PROVED for $d=13$ in the paper, CHECKED arithmetic extension. On a projective K3 surface suppose $\operatorname{NS}$ is the orthogonal sum of $U(d)$, $E_8(-1)$ and a negative definite even lattice, $d>1$. Here $U(d)$ has primitive null basis $e,f$ with $e\cdot f=d$, oriented so $e+f$ lies in the positive cone. For every integer $k\ge1$ one can choose a primitive nef base-point-free class of square $2k-2$ admitting a smooth irreducible curve avoiding any prescribed point.

## Why it works

CHECKED. Write $t=k-1$ and $(d-1)t=\sum_{i=1}^4 a_i^2$ by the CITED four-square theorem. Put $v=(a_1,-a_1,\ldots,a_4,-a_4)$ in $E_8(-1)$ by its even coordinate sum. Then $L=e+tf+v$ has square $2dt-2(d-1)t=2t$, is primitive, and pairs to $d$ with $f$. Reflect into the nef cone, carrying $f$ by the same isometry. Its divisibility and position in the closed positive cone persist.

CITED K3 facts. A primitive nef isotropic class gives an elliptic pencil. In the big case, base points would force $L=mE+B$, $m\ge2$, with $E^2=0,B^2=-2,E\cdot B=1$ for elliptic and rational curves. Now $E,E+B$ are primitive future null vectors pairing to one. Neither can be proportional to the transported $f$, since then $f$ would pair to one. Both therefore pair with it by at least $d$. This gives $d=L\cdot f\ge md$, impossible. Apply Bertini, using positive square to exclude a pencil and base-point freeness to avoid the specified point.

## Limits

ARGUED. This argument needs divisibility in the entire Néron–Severi lattice. A finite-index overlattice can spoil it. The case $k=0$ in the paper uses two orthogonal root summands instead. No existence result for K3 surfaces with arbitrary such lattice is assumed here beyond the stated hypothesis.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. The positivity comes from a Lorentzian intersection form plus integrality. Wilson trace weights vary continuously.
- Complex structures on connected sums of products of three-spheres (2026-12-26). PROVED use in §7. The prescribed genus fixes the Euler characteristic after surgery. The needed surface automorphism is CITED from McMullen.
