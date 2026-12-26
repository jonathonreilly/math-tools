---
name: Transported equal-charge cubature with two error orders
does: Discretize a smooth charge background by equal masses with second-order form error and fourth-order compressed error.
use_when: A singular kernel is tested on both arbitrary waves and a smooth low-dimensional subspace.
kind: construction
field: Continuum many-body theory
status: proved
checked: CHECKED here by continuity equation, near and far power counting, and the effect of rounding
source: [Family 275, §6, unit-nucleus replacement, and §7, complement elimination](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/QMA-hardness-of-continuum-Coulomb-energy-with-unit-nuclear-charges-September-24-2026/QMA-hardness-of-continuum-Coulomb-energy-with-unit-nuclear-charges-September-24-2026.pdf)
found: 2026-12-22
---

## Statement

PROVED in a growing slab. CHECKED fixed-box version. Tile a fixed box $\Omega\subset\mathbb R^3$ by cubes of side $h\le1$. Let $V\in C_c^6(\Omega)$, $\rho>0$, $q_t=\rho+t\Delta V/(4\pi)\ge\rho/2$ for $0\le t\le1$. Transport the eight product Gauss nodes per cube (center plus all choices of $\pm h/(2\sqrt3)$ in each direction) by the time-one map of $\dot b=-\nabla V(b)/(4\pi q_t(b))$. Give each mass $\rho h^3/8$. Let $R$ be the Coulomb potential with kernel $|x-b|^{-1}$ of this discrete measure minus $q_1\,db$ on $\Omega$. Then
\[
 |\langle u,Ru\rangle|\le C h^2\|u\|_{H^1(\mathbb R^3)}^2,\qquad
 \|PRP\|\le C_P h^4 .
\]
Here $P$ projects onto a fixed finite orthonormal family in $H^1$ whose pair-product Coulomb potentials have bounded derivatives through fourth order near the box. Constants may depend on geometry, $\rho,V$ and the family. Moving each node by $O(h^4)$ preserves both rates.

## Why it works

CHECKED. The continuity equation transports the constant density exactly. Taylor expansion **before** transport on the composed integrand costs $O(h^7)$ per cube by cubic exactness. For smooth matrix elements sum over $O(h^{-3})$ cubes. For the raw kernel the far cubes cost $O(h^4\int_{ch}^\infty r^{-5}r^2\,dr)=O(h^2)$ on bounded distances, and $O(h^4)$ farther out. Near continuous mass costs $O(h^2)$. For discrete poles apply Hardy with a cutoff on doubled $Ch$ balls. Their bounded overlap gives $C h^3(h^{-1}\|u\|^2+h\|\nabla u\|^2)$. A shift $\delta$ costs at most $4|\delta|\|\nabla u\|^2$ per unit charge by two translated Hardy bounds.

## Limits

The compressed rate requires smooth tested fields. It cannot hold pointwise at poles. Off-diagonal form error can be squared by completing the square only with a complementary coercivity bound. I did not recover all uniform constants for the paper's expanding slab, where naive volume factors can be fatal.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, untested. For a finite quadrature of a blocked link integral, estimate the error separately on retained characters and in the full energy form. Fail fast if the complementary coercivity vanishes faster than the squared coupling error, or if the character count restores a cutoff power. Euclidean Coulomb estimates do not give those Haar bounds.
