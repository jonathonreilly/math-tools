---
name: Local commutator support from orbit size
does: Limit the number of local central translations moving an object by the logarithm of its orbit.
use_when: Two independent families of symmetries commute off matching indices and the diagonal commutators act centrally.
kind: rigidity
field: Finite model theory and group actions
status: proved
checked: Codex by hand, checked the two pivot sets and derived the stronger isotropic bound with equality case
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000167-choiceless-cannot-solve-equations/tex/orbits.tex#L16-L33 (Small-orbit lemma. Group law in systems.tex lines 51–70)
found: 2026-12-22
---

## Statement

Let $p$ be prime, $Z$ a finite-dimensional $\mathbb F_p$-space, $z_1,\ldots,z_n\in Z$. Give $G=\mathbb F_p^n\times\mathbb F_p^n\times Z$ the product
$$(a,b,c)(a',b',c')=(a+a',b+b',c+c'+\sum_i a_i b_i'z_i).$$
For a $G$-set and point $x$ let $M=\{i:(0,0,z_i)x\ne x\}$. PROVED for grid faces with $Z$ the cycle space and $z_i$ their boundaries, $|M|\le2\log_p|Gx|$. The same proof applies here.

CHECKED strengthening. Write $H=\operatorname{Stab}(x)$ and $c=\operatorname{codim}_Z(H\cap Z)$. Then
$$|M|+c\le\log_p|Gx|.$$
In particular a nonempty moving set costs at least one more digit than its size.

## Why it works

PROVED route. Take pivot coordinates modulo the stabilizer in the first copy, then pivots among the remaining coordinates modulo the second stabilizer. Each list costs at most the orbit logarithm. Outside their union one can correct the same unit vector separately into each stabilizer, using disjoint pivots. The coordinatewise product is the original unit vector. Its commutator fixes $x$.

CHECKED alternative. Let $U$ be the image of $H$ in the first two coordinates. Counting fibers gives $\log_p|Gx|=2n-\dim U+c$. For $u,v\in U$, the commutator of any lifts in $H$ gives $\sum_i(a_i b'_i-a'_i b_i)z_i=0$ modulo $H\cap Z$. Extend scalars to a rational function field and apply a generic linear functional on the quotient, with independent indeterminates for its coordinates. Every nonzero image of $z_i$ now has nonzero scalar coefficient simultaneously. The resulting alternating form has rank $2|M|$, even at $p=2$. The extended $U$ is isotropic, so its dimension is at most the radical dimension $2n-2|M|$ plus $|M|$. No independence of the $z_i$ is needed.

## Limits

CHECKED sharpness. Take $Z=\mathbb F_p$, all $z_i=1$, and $x$ the identity coset of $H=\{(a,0,0)\}$. All $n$ indices move, $c=1$ and the orbit has size $p^{n+1}$. A small orbit of an object need not bound the orbits of its elements. I did not check the full logical simulation.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, failed for naive electric translations. On an SU(2) link the quaternion units have commutator $-1$, unlike U(1). On labels where the central sign acts trivially the commutator detects nothing. On charged labels the independent left translations generally change adjacent plaquette traces, so are not Wilson symmetries. Any use for low-mode counting must first give an actual invariant space and distinguish orbit size from vector-space dimension.
- Choiceless polynomial time (2026-12-22) — PROVED use in the grid construction. CHECKED the bound remains valid with dependent face boundaries.
