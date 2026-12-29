---
name: Three projected exit counts at every bond length
does: Lower-bounds planar boundary cost uniformly across a rotation orbit of arbitrary lattice displacements.
use_when: The energy is a summable nonnegative series of broken bonds on a triangular lattice.
kind: bound
field: Discrete geometry
status: proved
checked: CHECKED by Codex by the determinant change of coordinates, integer optimization and reindexing.
source: https://doi.org/10.5281/zenodo.25652216 Theorem 4.7, §§5.1 and 6.1–6.2, pp. 30–34
found: 2026-12-26
---

## Statement

**PROVED.** In triangular coordinates let $\tau(m,n)=(-m-n,m)$. For $T\subset\mathbb Z^2$ of finite size $N\ge1$ set $e_d=|\{p\in T:p+d\notin T\}|$ and $\Theta_d=e_d+e_{\tau d}+e_{\tau^2d}$. For every nonzero $d$,
$$12N\le\Theta_d^2+3.$$
If $b_d\ge0$ on nonzero displacements is summable and $\tau$-invariant, then
$$\tfrac12\sum_d b_de_d\ge\tfrac16\sqrt{12N-3}\sum_d b_d.$$
For $N\ge2$ one can replace the square root by $9\sqrt{N/7}$, sharp at the seven-site hexagon for nearest bonds.

## Why it works

**CHECKED.** Send $p$ to $(x,y)=(\det(d,p),\det(\tau d,p))$. This is injective since $\det(d,\tau d)=m^2+mn+n^2>0$. The three projections $x,y,x+y$ are constant under the corresponding steps since $d+\tau d+\tau^2d=0$. Each occupied line forces at least one exit by finiteness.

Let $A,B,C$ be the projection sizes. Remove the smallest column and largest row together. The sum is injective on their union, so repeating $k$ times costs at most $kC$ and leaves at most $(A-k)(B-k)$ sites. If one size exceeds the sum of the others, use the product of the smaller two. Otherwise take $k=\lfloor(A+B-C)/2\rfloor$. At the real optimum, the squared sum minus twelve times the bound is $(A+B-2C)^2+3(A-B)^2$. Rounding loses at most three. Average over the three rotations. For $N\ge7$ the pure square-root form follows directly, and for $2$ through $6$ the integer lower bounds are $5,6,7,8,9$.

## Limits

**ARGUED.** No primitivity or nearest-neighbour assumption enters. Attractive bonds give the required positive missing-bond prices. Signed weights and off-lattice deformations need additional estimates. I did not check the separate upper construction for general cluster sizes.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. A positive cost for every displaced cut would already require a Wilson estimate. Pure exit geometry also holds for abelian fields.
- Three-dimensional crystallization (2026-12-26) · ARGUED, untested. For a proposed lattice and attractive tail, first compare the best projected bound with the anisotropic surface energy of a large patch. This only addresses the on-lattice step.
