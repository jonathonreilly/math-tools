---
name: Exterior-power selection in a Grassmann bond integral
does: Reduces an exponential of one bilinear Grassmann coupling to its empty and full terms by Haar symmetry.
use_when: A compact-group bond enters once and its representation has no intermediate exterior invariants.
kind: algebraic
field: Lattice duality and representation theory
status: proved
checked: Checked the sign flip and determinant in Lemma 7 by hand and extended the argument by Haar projection. No formal replay.
source: https://doi.org/10.5281/zenodo.25685075, Viet Dang, Lemma 7, §3.1
found: 2026-12-27
---

## Statement

PROVED for $\mathrm{SO}(k)$ in the defining representation. CHECKED extension. Let $U$ be a continuous unitary representation of a compact group in dimension $k\ge1$, $\det U=1$, and suppose $\wedge^j U$ has no fixed vector for $0<j<k$. For $2k$ Grassmann generators $\xi_i,\eta_i$ and normalized Haar probability,
$$
 \int \exp\!\left(\sum_{i,j=1}^k \xi_i U_{ij}(g)\eta_j\right)dg
 =1+\prod_{i=1}^k \xi_i\eta_i .
$$

## Why it works

The even factors $\xi_i(U\eta)_i$ commute and square to zero. In the product expansion the degree-$j$ coefficients in rows and columns are signed minors. Their averages are matrix entries of the projection onto the fixed vectors of $\wedge^j U$. The full minor is the determinant. For real rotations flip one selected and one omitted row to kill each intermediate term.

## Limits

The statement needs Haar measure and the particular representation seen by the entire bond. An interaction changes the averaging measure. Repetition introduces extra invariants.

## Tried on

- Yang–Mills (2026-12-27), CHECKED. Works on one fundamental SU(2) doublet. Fails for two copies because the top wedge of the first is an invariant of intermediate degree in the direct sum. Check this before counting loops with repeated edges. The source's Ising encoding uses infinite gauge coupling and additional matter.

