---
name: Detecting compact polygonal functions by opposite jumps
does: Proves finite generation of a translation module from finitely many vertex orbits.
use_when: Edges have infinitely many lengths but possible intersections and directions have finite orbit data.
kind: algebraic
field: Group homology and tilings
status: proved
checked: Codex checked the integral germ quotient and propagation of vanishing jumps along complete lines.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-Infinite-Finitely-Presented-Simple-Amenable-Group-September-23-2026/paper.pdf §2.1 and §5.4, corner symbols and polygonal coefficients
found: 2026-12-28
---

## Statement

**PROVED** for translations by $H=\mathbb Z[(1+\sqrt5)/2]^2$ with lines at levels in the quadratic ring for $x,y,y-\lambda x,x-\lambda y$, $\lambda$ a positive integral power of the golden ratio. **CHECKED** general form. Let a finitely generated additive subgroup $H\subset\mathbb R^2$ preserve a family of complete lines in finitely many directions, with finitely many $H$-orbits of intersections of nonparallel lines. Let $L$ be the integer-valued compactly supported step functions constant on chambers of some finite subarrangement, ignoring boundaries. Then $L$ embeds as a $\mathbb Z[H]$-module in
\[
 \bigoplus_{z\ \mathrm{mod}\ H}\mathbb Z[H]^{\,r(z)-1}
\]
where $r(z)$ counts incident lines at an intersection and the sum takes one representative per orbit. In particular $L$ is finitely generated, and for a finitely generated abelian group $K$ with trivial action, all $H_i(H,L\otimes_{\mathbb Z}K)$ are finitely generated abelian groups.

## Why it works

**CHECKED.** Take cyclic sector values $a_i$ about $z$ and jumps $d_i=a_{i+1}-a_i$ modulo $2r$. Record $d_i+d_{i+r}$ for $0\le i<r$. Their sum is zero. Every such zero-sum vector $q$ occurs from differences $(q,0)$. The kernel consists precisely of constants and integral sums of half-plane germs since the opposite difference pairs generate it. Only crossings of defining lines contribute. If all records vanish, the oriented jump on each line continues unchanged through all vertices. Far away it vanishes by compact support. Hence the function is constant and zero.

Translations act freely on points. The target is finite free and the Laurent group ring is Noetherian. First deduce finite generation, then tensor. The Koszul complex for the generators minus one has finitely generated homology over the ring and these differences act null-homotopically by exterior multiplication. The action thus factors through $\mathbb Z$.

## Limits

A whole half-plane defeats injectivity without compact support. Do not assume tensoring preserves the injection. The paper needs further stabilization and group completion for the Schur multiplier. I did not verify those steps.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), no direct use.** A winding sheet on a torus can have constant jump with no corners. The first injectivity test fails without charging the global sector.
- **ARGUED · Homology of cut-and-project tilings (2026-12-28), untested for other windows.** Check finite incidence orbits before attempting to enumerate polygon shapes.
