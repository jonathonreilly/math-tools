---
name: Charging a boundary by reflected two-site patterns
does: Convert a reflection inequality on different occupied spaces into an explicit penalty per missing bond.
use_when: Filling a reflected half duplicates favorable terms but empty sites change the Hilbert space.
kind: bound
field: Quantum lattice systems
status: proved
checked: Schmidt comparison, repeated pattern cost and bond multiplicity (Codex, by hand)
source: https://hexagonmath.org/2612.08074v1 §§2.1–2.3 Lemmas 2.1–2.3 pp. 3–5
found: 2026-12-26
---

## Statement

PROVED. On $(\mathbb Z/L\mathbb Z)^d$, $4\mid L$, $L\ge4$, $d\ge1$, put one spin half on each site of $S$. Let $A(S)$ be the top eigenvalue of the sum of singlet projectors over internal nearest-neighbor edges, $a=A(\Lambda)/|\Lambda|$, and $b(S)$ the number of edges with exactly one end in $S$. Then
$$A(S)\le a|S|-\frac{a-d/2}{2d}\,b(S).$$
For exchange $-J$ times that sum, $J>0$, and forbidden double occupancy, a hopping amplitude $t$ costs at most $|t|b(S)$ in the quadratic-form comparison on occupation sectors.

## Why it works

Reflection plus spin reversal writes a crossing projector as $1/4+\sum_\alpha S^\alpha\otimes\Theta S^\alpha\Theta^{-1}$. In Schmidt bases each cross term is bounded by half the two squared matrix-element sums. This compares with the mean of the two reflected copies, including extra nonnegative projectors where one side lacked a site.

CHECKED. Tile along one axis with dimers. Subtract the sum over dimers of the energies of their reflected periodic patterns divided by the number of dimers. Reflection preserves the averaged subtraction, so both reflections of a maximizing pattern also maximize. Doubling a longest equal run of layers until constant, one direction at a time, yields maximum zero. A full dimer costs $2a$, an empty one zero. A repeated singleton has degree $z=2d-1$ on occupied sites. The central-spin sum $z/4-\mathbf S_0\cdot\mathbf S'$ is at most $(z+1)/2=d$ by spin addition. Count each edge twice, giving at most $d/2$ per dimer. Average over $2d$ tilings. Each boundary bond is a split dimer exactly once. Hop terms pair configurations involutively on precisely these bonds, so $2uv\le u^2+v^2$ pays for them.

## Limits

The paper also lower bounds $a-d/2$ variationally. That bound and thermodynamic conclusions were not checked. Reflections need the period divisibility and the sign of the unmatched terms.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Untested. Try reflecting a local defect of the replica seam into an alternating periodic defect. First test whether the reflection bound controls the required *upper* cost after subtracting matched backgrounds. A positive interface area alone has the wrong scaling for fixed physical size.
