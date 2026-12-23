---
name: Counting transport edges by shifted cumulative masses
does: Bounds the upper hull of a two-moment transport projection polynomially even for arbitrary positive weights.
use_when: A quadratic transport optimum is convex in one moment and linear in another.
kind: counting
field: Optimal transport
status: proved
checked: Codex checked the moment identity, noninterleaving argument and run count
source: https://hexagonmath.org/2612.05866v1 §§3–5, Theorem 4.1 and Lemmas 4.2–4.6 (4–9)
found: 2026-12-22
---

## Statement

PROVED · Take strictly sorted real supports \(x_i,y_j\), positive probability vectors \(r,s\) of lengths \(m,n\), \(N=mn\). Project nonnegative couplings \(P\) to \((B,A)=(E_P XY,E_P X^2Y^2)\). The number of vertices on the upper chain is at most
\[
 2+\binom m2\binom n2+4(N^3+2N^4+2N^6).
\]
For centered marginals maximize \(A+2B^2\) on these vertices to minimize \(E[((X-X')^2-(Y-Y')^2)^2]\) for two independent paired draws. Expose new upper vertices recursively by optimizing the linear functional normal to the current chord, breaking ties by least \(B\).

## Why it works

CHECKED · The mixed fourth moment is \(2A+2E X^2 E Y^2+4B^2\). Each upper edge gives a transport edge in its exposed face with varying \(B\), hence an alternating cycle \(Z\) and parameter \(\lambda=-A(Z)/B(Z)\). Reflect for negative parameters and handle zero separately. For \(\lambda>0\) the swap inequality for active cells is
\((x-x')(y-y')[\lambda+(x+x')(y+y')]\ge0\).
If two rows use column \(j\), any intervening row using \(v\ne j\) has \(|y_v|<|y_j|\). Otherwise the cost difference favoring \(v\) is strictly convex or nonconstant affine and cannot dominate both endpoint values. This forbids interleaving chords.

PROVED · Lemmas 4.3–4.5 force a monotone staircase plus one closing cell after transposition if necessary. On the staircase at most one cell has \(\lambda+4xy<0\). Between regular cells on a jump, skipped indices spend their whole marginal on that jump. CHECKED · Expand the jumps. On a regular run from \((a,b)\) to \((c,d)\), interior margins are fully spent, so successive steps merge two cumulative margin lists with one relative shift. Positivity excludes ties. At most \(1+(c-a)(d-b)\le N\) orders occur. Endpoints and turns recover the run. Thus there are at most \(N^3\) runs, and an interior exception between two runs has at most two corner choices. Include the end exceptions, short cycles and orientations.

## Limits

The single-exception lemma uses this exact cost. I did not exhaustively verify the corner cases of that lemma or the bit-complexity and continuous-law results. The bound concerns the upper chain and gives no dimension-free algorithm.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No use seen for the present trace. Even if holonomy angles are scalar, their joint cost has no demonstrated two-moment reduction.
