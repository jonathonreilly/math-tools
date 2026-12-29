---
name: Isospectral switching by a rank-one half-integral shear
does: Use two binary projection matrices to construct a nonisometric partner with identical lengths.
use_when: The metric decomposes into three free blocks but the integral lattice does not split.
kind: construction
field: Lattice spectra
status: proved
checked: Codex checked parity preservation, involution, lattice indices and the seven-choice separation test by hand.
source: https://doi.org/10.5281/zenodo.25654755 Main PDF §13 pp. 16–18, Proposition 6 and Lemma 8 p. 20
found: 2026-12-26
---

## Statement

PROVED. For $Q>0$ real symmetric, $n\ge5$, suppose its rational coefficient span closed linearly under $H\mapsto HG^{-1}H$ (rational positive base $G$ in the span) consists of **all** block forms on a rational splitting of sizes $1,2,n-3$. The span is obtained by expanding entries in a basis over $\mathbb Q$ and taking the real span of the coefficient matrices. Let $E,P$ project onto line and plane along the remaining summands. Set $U=4E,V=4P$. The paper gives a second integral-isometry class with the same lengths and multiplicities iff $U,V$ are integral and, modulo two,
$$\operatorname{rank}\bar U=1,\quad\operatorname{rank}\bar V=2,\quad\bar V(\ker\bar U)=\operatorname{im}\bar U.$$
Choose a column $u$ of $U$ nonzero mod two and a row $v$ of $V$ independent mod two of the row space of $U$. Put $S=I+uv/2$. The partner is $S^TQS$.

## Why it works

CHECKED sufficiency. Since $vu=0$, the determinant is one. Write $\bar U=\bar u c$. On $\ker c$ we have $\bar Vx=\bar u\bar vx$. For $vx$ even keep $x$. Otherwise negate the line if $cx=1$, or the plane if $cx=0$ (binary tests). The displacement is $-Ux/2$ or $-Vx/2$, congruent to $u/2$ modulo integers. This lands in $S\mathbb Z^n$. The tests persist there since $Uu=4u, Vu=0$ and the corresponding rows only change sign. The same rule inverts the map. It preserves each block norm.

An isometry at this particular $Q$ extends by rational linearity and closure to every block form, hence is a block sign. Modulo global sign, the identity and flips of line, plane or both give intersection indices $1,2,4,4$ with the original lattice by the binary ranks. The line flip uses kernel $c$ while the shear uses $\ker\bar v$, distinct.

## Limits

Necessity uses the global classification on pp. 8–15. For detecting the split, the commutant of all $G^{-1}H$ must be three dimensional with rational basis $X,Y,Z$. Try $X+jY+j^2Z$ for $j=0,\ldots,6$. Each pair of block scalars can tie at most twice. Verify rational eigenvalues, ranks and projections. Splitting $Q$ alone is insufficient to exclude an accidental isometry.

## Tried on

- Isospectral multiplicities (2026-12-26) — PROVED construction at the extremal dimension. To look for several partners below it, test whether different parity switches are related by one integral isometry.
- Yang–Mills (2026-12-26) — ARGUED, no direct use. A multiplicity-preserving rearrangement leaves the whole heat trace unchanged.
