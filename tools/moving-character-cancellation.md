---
name: Cancellation against moving character labels
does: Rule out persistent average correlations between a mixing zero-entropy process and an automorphism orbit of orthogonal characters under arbitrary coupling.
use_when: Labels move by one group automorphism, while the joint law need not be stationary.
kind: rigidity
field: Ergodic theory
status: proved
checked: CHECKED by Codex by hand for the torsion step and a quantitative entropy variant via conditional Jensen.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Rokhlins-multiple-mixing-problem-for-one-transformation-September-23-2026/paper.pdf §6, orbit cancellation and its three lemmas, §7 application
found: 2026-12-22
---

## Statement

**PROVED.** Let $x$ on a probability space $(Y,\eta)$ have the law of a two-sided stationary mixing finite-alphabet shift $T$ of Shannon entropy rate zero. For a countable abelian group $L$ take unimodular functions $\chi_l$ on $Y$ with $\chi_0=1$, products equal to $\chi_{l+l'}$ up to constant phase, and zero mean for nonzero labels. For any automorphism $G$ of $L$, any $l$ and centered finite-valued one-site $f$,
$$N^{-1}\sum_{r<N}|E f(T^r x)\overline{\chi_{G^r l}}|\longrightarrow0.$$
For polynomial labels $\sum_{j\le d}\binom rj l_j$ the same holds for bounded centered $f$ in any mixing system, without the entropy condition.

## Why it works

A nonempty relation with coefficients $\pm1$ among distinct iterates has unit end coefficients. Hence the two-sided orbit generates a finitely generated group. On its free quotient an expanding eigenvalue gives a left eigenfunctional nonzero on the cyclic generator. Pass to progressions with growth factor above 2, so no finite signed sum vanishes. Without expansion the determinant and bounded integer coefficients of the characteristic polynomials of powers force roots of unity. Take a power unipotent on the quotient and trivial on torsion. One **extra** finite difference kills the torsion left by the quotient calculation. The binomial expansion is polynomial. In that case align the correlations by deterministic phases, difference the vectors at lag $h$ and apply induction to the centered product $(f\circ T^h)\bar f-E[(f\circ T^h)\bar f]$. Mixing kills its discarded mean as $h\to\infty$. Hilbert-space van der Corput finishes.

**CHECKED stronger finite estimate.** On any $n$ labels with no nonempty signed sum zero, for a finite random word $W=(W_i)$ in the unit disk,
$$n^{-1}\sum_i|E W_i\bar\chi_{l_i}|\le\sqrt{2H(W)/n}$$
in nats. For fixed phased word $w$, let $S_w=\sum_i\Re(w_i\bar\chi_{l_i})$. Bound each exponential on $[-1,1]$ by the chord $\cosh t+x\sinh t$. Every nonconstant product vanishes on averaging, so $E e^{tS_w}\le e^{nt^2/2}$. On a word event of probability $p$, conditional Jensen therefore gives $t E[S_w\mid W=w]\le nt^2/2-\log p$ (absorb the same deterministic aligning phases in each word). Average and optimize. This avoids assuming that conditioning preserves orthogonality. A fixed progression word has sublinear entropy by comparison to its enclosing window.

## Limits

Distinct orthogonal labels alone need not be dissociated. The progression step can depend on the orbit. This gives a Cesàro conclusion with no general exponential rate. The construction of the moving labels from a failure of multiple mixing is a separate part of the paper.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, failed as a direct gap route. The hypotheses already require mixing and no rate survives polynomial differencing. A Haar character without multiplicative closure up to phase also fails the premise.
- ARGUED (2026-12-22) · Untested. In Sarnak's disjointness problem, first seek a character model of the comparison weight with a dissociated subsequence of positive density. A positive-entropy observed word or abundant short signed relations defeats that particular estimate.
