---
name: Nearly identical marginals of ordered embeddings
does: Randomize the ambient positions of an ordered pattern so that every triple has nearly the same distribution.
use_when: Comparisons must keep order but their absolute ranks could disclose which comparison was sampled.
kind: construction
field: Combinatorics and approximation hardness
status: proved
checked: CHECKED by Codex by reconstructing the mixed-test coloring and extending it to several arities on paper. No bound on Ramsey efficiency.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Constant-factor-hardness-of-directed-feedback-vertex-set-September-23-2026/paper.pdf §4, rank spreading.
found: 2026-12-26
---

## Statement

PROVED · Given integer \(L\ge3\) and \(\eta>0\), there exist \(N\ge L\) and a rational law on strictly increasing embeddings \(\psi:[L]\to[N]\) such that for all triples \(I,I'\subset[L]\) the two increasing image tuples have total variation distance at most \(\eta\). A single law works against all events.

CHECKED · The same conclusion holds simultaneously for all pairs of equal-sized subsets of each size in any prescribed nonempty set of arities \(K\subseteq[1,L]\). This extension is used in the separate finite proof in list-alignment.

## Why it works

PROVED · Play embeddings against tests \((I,I',A)\), paying the difference of the two membership indicators for \(A\) in the ordered image space. Fix an arbitrary mixture of tests. For each pair record the conditional probability of membership of any proposed tuple, setting it to zero for a pair of zero mass. Color each ambient tuple by all these probabilities rounded into bins of width \(\delta<\eta/2\). At arity \(k\) at most \(\lceil1/\delta\rceil^{\binom Lk^2}\) colors suffice. This count precedes the adversary's choice.

CHECKED · Choose sizes backwards by the CITED finite Ramsey theorem, then thin successively for the prescribed arities. The increasing enumeration of the final homogeneous \(L\)-set has payoff at most \(\delta\) against the mixture. CITED finite minimax interchanges the order. Approximate the resulting law within \(\ell^1\) error less than \(\eta/2\) by rational probabilities. Both test orders are available, so one-sided payoffs suffice.

## Limits

The comparison is marginal. With two distinct triples their equality in a shared realization has probability zero. This method gives extremely large \(N\). For rational tolerance the finite LP can be searched at increasing \(N\).

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. Randomizing physical radii may erase the fixed ratio of two boxes. Test the event that the larger side is twice the smaller. Arbitrary increasing embeddings do not preserve it.
- Distributional list alignment (2026-12-26) · CHECKED on paper. Spare ranks between retained ones let a single marginal comparison pay for a misplaced cut.
