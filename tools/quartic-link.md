---
name: Exclude a finite orbit matching by a fourth moment
does: Tests all orthogonal placements at once by comparing finite matrices of shell moments.
use_when: Two five-dimensional lattices have identical length data and a finite group is proposed to explain the equality.
kind: rigidity
field: Spectral geometry
status: proved
checked: CHECKED by Codex for the common lattice reduction, packing integral, divisibility and Gram contradiction. Computed shell ranks were not replayed.
source: https://doi.org/10.5281/zenodo.25652794 main PDF §§8–9 pp. 12–14 Lemma 6 and Proposition 7, companion §§3–4 pp. 3–4 Lemma 2
found: 2026-12-26
---

## Statement

PROVED. Let \(L,M\) be full Euclidean lattices in dimension five. A link means isometric linear placements and a finite orthogonal group whose every orbit contains equal numbers of points of the two placed lattices. For finitely many common radii form \(A_L,A_M\), one row per radius, summing all 70 quartic monomials over each shell in the original coordinates. Use both signs. If \(A_L\) has rank 70 and
\[
 \mathrm{im}(A_L)\cap\mathrm{im}(A_M)=
 \mathrm{span}\big\{ A_L(\|x\|^4)\big\},
\]
there is no link. Here matrices act on coefficient vectors. A change of basis multiplies a matrix on the right by an invertible matrix.

## Why it works

CHECKED. In a link, finitely many group translates of \(M\) cover \(L\) by their union. Some rational span must contain the rational span of \(L\), since finitely many proper rational subspaces cannot cover a lattice. Replace \(M\) by this translate. Write \(V\) for the common rational span and \(K\) for its stabilizer in the group. Away from finitely many proper rational subspaces of \(V\), only elements of \(K\) contribute to either orbit count, with a common stabilizer multiplicity. The sums of lattice indicators over \(K\) are periodic under the full lattice \(J=\bigcap_{g\in K}g(L\cap M)\). Each translate of \(J\) in \(V\) meets the good set, by taking a lattice direction outside all exceptional subspaces. Hence the counts agree everywhere for \(K\). Its invariant quartics have matching shell sums in the two placements.

The shortest shell \(S\) of \(J\) supplies the invariant \(P(y)=\sum_{x\in S}\langle x,y\rangle^4\). It cannot be radial. Let \(m,m^*\) be the shortest squared lengths in \(J,J^*\), \(N=|S|\). The sum of \((1-2\|x-y\|^2/m)_+\) over \(J\) is at most one. For \(k>0\) contributing points, their squared distances from \(y\) sum to at least \(k^{-1}\) times the sum of pairwise squared distances, hence at least \((k-1)m/2\). Integrate over a cell to get \(\mathrm{covol}(J)\ge(2V_5/7)(m/2)^{5/2}\), with \(V_5=8\pi^2/15>7/2\). Multiply by the dual bound to obtain \(mm^*<4\). Thus shortest primal and dual vectors have integral pairings in \(0,\pm1\).

If radial, two Laplacians give the second and fourth sums \(Nm\|y\|^2/5,\ 3Nm^2\|y\|^4/35\). They agree at a shortest dual vector, forcing \(mm^*=7/3\) and even \(7N/15\). So \(30\mid N\). Normalize the shortest vectors to unit length. With one fixed and its two signs removed from the sum, all remaining absolute inner products are at most \(1/2\) by minimality. Hence \(3N/35-2\le(N/5-2)/4\), so \(N\le42\) and \(N=30\). The 28 remaining squared products have sum 4 and sum of squares \(4/7\), forcing all to equal \(1/7\). Select one vector per antipodal pair. Its Gram matrix satisfies \(G^2=3G\) by the second moment. The integer matrix \(C=\sqrt7(G-I)\) would obey \(C^2=14I+\sqrt7C\), impossible at an off-diagonal entry. This proves nonradiality. Injectivity on the first lattice now contradicts the column intersection.

## Limits

A larger intersection leaves room for nonradial invariants. PROVED refinement in the companion. Require equality of multisets of quartic values on each shell before taking sums. If on the unit sphere only polynomials of degree at most two in a rank-three projection length squared \(p\) survive, a nonconstant invariant forces \(p\circ g=p\) or \(p\circ g=c-p\) by polynomial factorization after homogenizing. Rank multiplicities exclude the latter. This reduces the group to the two summands. The numerical rank tests and subsequent model-specific restrictions are separate.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, no direct use. Transfer eigenstates have no specified rank-five lattice or integral dual pairing. Equality of traces by itself supplies no orbit link.
- Isospectral flat tori (2026-12-26), CITED, worked in the paper for missing links. For a new pair check the maximal rank of each lattice's shell matrix first. Strong internal automorphisms can prevent injectivity even with unlimited radii.
