---
name: Packing marked chains despite density reversals
does: Bound the total mass of entire terminal cells even when each point chooses its own chain of scales.
use_when: A positive fraction escapes each density increase but successive witnesses can skip earlier stopping cells.
kind: concentration
field: Geometric measure theory
status: proved
checked: Codex checked both stopping rules and derived two further bounds by hand without a density band.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Almost-everywhere-regularity-of-stationary-integral-varifolds-September-23-2026/paper.pdf §6, dyadic packing lemma and contact charging
found: 2026-12-22
---

## Statement

**PROVED.** In a dyadic forest of disjoint half-open roots with union $X$, give a finite positive measure $\nu$ the densities $d(P)=\nu(P)/|P|$. Mark any cubes with $0<\lambda_-\le d(P)\le\lambda_+<\infty$ subject to the following condition. For each mark $P$, a subset of mass at least $\zeta\nu(P)$ sees $d(R)\le Ld(P)$ at every descendant $R$ containing the point, where $L\ge1$ and $0<\zeta<1$. For $R_*>e$, $S>LR_*$, let $E_N$ be the union of the last **whole** cubes in all strictly nested chains of $N\ge1$ marks with successive densities increasing by factors at least $S$. Then
\[
 \nu(E_N)\le\left[(1-\zeta)^{N-1}
 +\frac e{R_*}\left(1+\left\lfloor\log(\lambda_+/\lambda_-)\right\rfloor\right)\right]\nu(X).
\]

**CHECKED · Stronger version derived here.** There is no need to put the marked densities in a fixed band. Take any countable forest of successively refining partitions, with cells of positive finite reference mass $\mu(P)$, and put $d(P)=\nu(P)/\mu(P)$. Mark cells of positive density satisfying the same escape condition. For **every** $S>1$, define
\[
 b=\frac{2L+\zeta}{2L+\zeta/S}>1.
\]
Then $\nu(E_N)/\nu(X)\le 1/(b^N-1)$ when $\nu(X)>0$. If $L/S<\zeta$ there is also the short bound
\[
 \nu(E_N)/\nu(X)\le(1-\zeta+L/S)^{N-1}.
\]
These statements are deductions from the stopping idea. The paper gives the band estimate above.

## Why it works

**PROVED.** For levels $b=\lambda_-e^j\le\lambda_+$, $j\ge0$ integral, stop at the first cells of density at least $b$, then the first descendants of density at most $eb/R_*$. In each high cell $H$ the low cells have total mass at most $eb|H|/R_*\le e\nu(H)/R_*$. Summing levels pays for every band-to-band drop by a factor $R_*$ anywhere on the ancestry.

Independently take first marks, stop below each at the first strict crossing of $Ld(P)$, then take first marks again, allowing the crossing cell itself. Each generation retains at most $1-\zeta$ of the previous mass. Outside the paid drops, if a generation cell $P_j$ contains witness $W_j$, then $d(W_j)>d(P_j)/R_*$, so $W_{j+1}$ forces a crossing by the time it is reached. Induct from the first mark. Every terminal cell is covered by the drop set or generation $N$.

**CHECKED.** Only disjointness and additivity of the reference volume enter. The proof works verbatim for countably branching, levelled refining partitions with a positive finite reference measure on each cell, using that measure in place of volume. For a terminal cell the entire finite ancestry is shared, which explains why its whole mass is covered. No measurable rule for choosing witnesses is needed.

**CHECKED · Proof without bands.** Given a marked cell $P$, use probability $\nu(\cdot\mid P)$. The chance that *any* descendant along the path has density $\le u d(P)$ is at most $u$ for $0<u<1$. Sum the $\nu$-mass of the disjoint first such cells, bounded by $u d(P)$ times the sum of their reference masses. For $u\ge1$ the probability bound is trivial.

For the short bound start at the first mark $P$ and interrupt the path at the first density $>Ld(P)$ or $\le Ld(P)/S$. Restart at the first mark at or after interruption. The chance of restarting is at most $1-\zeta+L/S$. Before interruption the ratio between any two densities is strictly less than $S$. Each segment thus contains at most one member of any witness chain. Iterate conditional bounds on disjoint restart cells.

For all $S>1$, interrupt **only** at the upper exit and restart as above. First truncate to a finite number of levels. In the segment from $P$ up to but excluding its upper exit let $X_P$ be the maximum length of a factor-$S$ marked chain on the sampled path. If $X_P\ge n$, the first member of such a chain has density at most $LS^{1-n}d(P)$. Hence
\[
 \mathbb E_P(b^{X_P}-1)\le (b-1)\sum_{n\ge1} b^{n-1}L S^{1-n}
 =\frac{(b-1)L}{1-b/S}=\zeta/2.
\]
Here $1<b<S$. The chance of restart is at most $1-\zeta$, so $\mathbb E_P[b^{X_P}\mathbf1_{\rm restart}]\le1-\zeta/2$. Let $W$ be the sum of segment maxima on the path. Conditional on a specified restart cell the previous segment is fixed by its ancestry. Backward induction gives $\mathbb E_P(b^W-1)\le\zeta/2+(1-\zeta/2)\cdot1=1$, using the same bound for the continuation. No independence is required. Average over first marks, giving zero contribution before any mark. Every point of a terminal witness cell has $W\ge N$. Apply Markov to $b^W-1$, then exhaust the depths using the increasing events that a finite chain has occurred.

## Limits

**ARGUED.** In the original bound a large band costs its log width. The new constants instead deteriorate as the escape fraction tends to zero or the growth factor tends to one. A narrow band may contain no chain since $\lambda_+/\lambda_-\ge S^{N-1}$ is necessary. Paying for jumps with the mass of a different measure invalidates the iteration. The condition on all descendants is stronger than an escape fraction at the very next level.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), worth testing.** Use coarse gauge-invariant partitions of boundary data. Compare a positive excited-state diagonal measure to the vacuum diagonal measure after taking transfer powers. First check that a large excited trace forces many increases of this likelihood ratio on a fixed fraction of its own mass. Equal diagonals of orthogonal Fourier modes on an abelian circle kill any purely spectral or positivity-based proof. Require a Wilson-specific reason for separation and a bound on the total starting mass uniform in the cutoff. See [the transfer test](../work/openai/b23/transfer.md) for a class-kernel counterexample and the [stopped comparison](stopped-pairing.md) using joint slice probabilities.
- **ARGUED · Three-dimensional Navier–Stokes regularity (2026-12-22).** Try the positive dissipation measure on nested parabolic boxes. Check the escape fraction at a hypothetical self-similar concentration. Even exponential suppression in dissipation mass does not exclude isolated singular points without a quantitative lower mass or covering argument.
