---
name: Projection angle from the surviving fraction of an orbit
does: Turn a support test on each averaging orbit into a lower bound for a sum of projection losses.
use_when: A change of basis makes one average diagonal and a neighboring average constant on each orbit.
kind: decay-and-gaps
field: Finite group representations and random walks
status: proved
checked: CHECKED by Codex by compressing the test to the invariant space and by a compact group calculation below.
source: [115 · neighbor lemma](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000115-reversible-circuits-spectral-gap/tex/ring.tex#L49-L75) [114 · character orbits](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000114-t-wise-independence-linear-rounds/tex/angles.tex#L20-L23) [113 · character orbits](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000113-aes-like-t-wise-independence/tex/angles.tex#L26-L29)
found: 2026-12-22
---

## Statement

**PROVED** in the orbit calculation of 115. On a finite set with positive weights let $P$ multiply by $1_A$ and $Q$ average with those weights on each cell $B$ of a partition. Write $p_B=\mu(A\mid B)$. Suppose each $p_B$ is either one or at most $p<1$. For $J$ the orthogonal projection onto the common fixed space,
$$
\|PQ-J\|\le\sqrt p,\qquad (I-P)+(I-Q)\ \ge\ (1-\sqrt p)(I-J).
$$
The note uses uniform weights. **CHECKED** the weighted statement by the same argument.

**PROVED** in 113–114. In a finite-dimensional unitary representation take finite groups $X\le N$, $N$ abelian, and $Y$ normalizing $N$. Write $P_U$ for averaging over $U$. If every nontrivial character of $N$ is trivial on $y^{-1}Xy$ for at most a fraction $p$ of $y\in Y$, then for $P_Yf=f$,
$$
\|(I-P_X)f\|^2\ \ge\ (1-p)\|(I-P_N)f\|^2 .
$$

## Why it works

**CHECKED.** On each cell $QPQ=p_B Q$. Cells with $p_B=1$ contribute to $J$ and must be removed first. Otherwise the two normalized indicators of $B$ and $B\cap A$ have inner product $\sqrt{p_B}$ when the latter exists. Their span gives the two eigenvalues $1\pm\sqrt{p_B}$ of the loss sum. The orthogonal complement costs at least one. For characters, average $P_{y^{-1}Xy}$ over $y$. On each character space this is precisely its survival fraction. In 115 a Fourier transform gives several simultaneous tests. One nonconstant test on the orbit suffices, with no factor for the number of tests. Uniformity on four bits gives $1/16$, and a cubic on 64 elements costs at most $3/64$ by **CITED** Schwartz–Zippel. Thus the pair loses at least $3/4$ off its kernel.

For a ring of at least three projections with nonneighbors commuting, put $H=\sum_i(I-P_i)$. Squaring each adjacent loss sum bounds its cross term below by $-\sqrt p$ times the pair sum. All other cross terms are positive semidefinite. Thus $H^2\ge(1-2\sqrt p)H$. This recovers $1/2$ in 115. Long products need only identify $\ker H$. Their lengths cost nothing in this bound.

## Limits

One cell of probability just below one can destroy the estimate, however small the cell. A ring needs $p<1/4$. For 115 the common kernel on distinct tuples is identified separately by transitivity through $2^n-2$ points. I did not replay the supplied formalization. This tool supplies the local constant missing from the library's face-square argument.

## Tried on

- **CHECKED by hand · SU(2) at Haar (2026-12-22).** Let a compact group act unitarily and continuously. Average the projection onto $K$-fixed vectors over all conjugates of $K$. On irrep $V$ the answer is $(\dim V^K/\dim V)I$ by Schur's lemma and trace, also with multiplicity. In SU(2) take $K$ the normalizer of a maximal torus. In spin $j$, half-integer spins have no weight zero. On the one zero-weight line for integer $j$, the Weyl lift acts by $(-1)^j$ (exchange the factors in $z_1^jz_2^j$ with one minus sign). Thus the largest nontrivial fraction is $1/5$, attained at spin two. A torus alone gives $1/3$ and fails the ring test. For an actual pair one may take left translations by $K$ and conjugation averaging on $L^2(SU(2))$. On class functions the conjugated projection calculation gives the bound, with equality on the spin-two character.
- **ARGUED · Wilson gap (2026-12-22), open.** First check unitarity for the real measure and whether the update preserves the physical test space. Left multiplication of one tilted link changes its density. The Haar value cannot be used there. See [the conditional circle comparison](circle-redraw.md) for a weaker result and [the tilted-pair test](tilted-angle.md) for a gauge-invariant obstruction to transplanting the Haar constant. Gauge transformations alone fix every physical test, so their kernel is too large. No physical transfer estimate follows.
