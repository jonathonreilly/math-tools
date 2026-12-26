---
name: A single interval for repeated hidden hits
does: Rewrite a path average with many repeated tests as one birth and one termination per hidden variable.
use_when: Active observations are exact matches and unmarked matches incur multiplicative damping.
kind: comparison
field: Probability and analytic number theory
status: proved
checked: CHECKED by Codex by splitting all subsets at their extrema and testing the one-hit and two-hit cases. Analytic norm estimates excluded.
source: Transference, one prime https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Weighted-Dilation-Graphs-Smooth-Shifted-Primes-and-Totient-Fibers-September-24-2026/build/sections/02-transference.tex#L316-L394 | Exact memory identity https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Weighted-Dilation-Graphs-Smooth-Shifted-Primes-and-Totient-Fibers-September-24-2026/build/sections/02-transference.tex#L523-L581 | Signed memory, projective line https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Poisson-Dirichlet-Law-for-Prime-Predecessors-September-24-2026/build/sections/04-memory.tex#L43-L142
found: 2026-12-26
---

## Statement

PROVED for residue and projective-line tests. CHECKED common version. Let \(X\) be uniform on \(d\) symbols, \(x_i\) fixed symbols at times \(0,\ldots,N\), \(A\) the active times, \(0\le q_i\le1\), \(\eta_i=1-q_i\), \(H_i=1_{X=x_i}\). Evaluate
\[
 W=E\prod_{i\in A}H_i\prod_{i\notin A}(1-\eta_i H_i).
\]
With no active time put \(b=1-d^{-1}\sum_i\eta_i\). Then
\[
 W=b+d^{-1}\sum_{j<k:x_j=x_k}\eta_j\eta_k
       \prod_{j<i<k:x_i=x_j}q_i .
\]
With active times, incompatible active symbols give zero. Otherwise, start with their hull \([a,c]\) and common symbol \(x\). Independently leave each end in place or extend it to one matching time strictly outside on its side. For each resulting interval take \(1/d\), multiply by \(-\eta_j\) for each new end \(j\), and by \(q_i\) for each strictly interior inactive match. Sum over these intervals, including the unextended one. This also works for \(a=c\).

For independent variables and fixed path tests, multiply the formulas. Where \(b>0\) for each variable, factor all baselines out and charge \(1/(db)\) per represented variable, even across several active runs.

## Why it works

Expand the inactive product. With no imposed hit, empty and singletons give \(b\). Group larger subsets by first and last selected hit and sum freely between. With an active core, do this on each outside tail using only the outermost selected hit. At a return the stored symbol is tested with **counting measure**, avoiding a second probability charge. For two equal inactive tests one gets \(1-(\eta_0+\eta_1-\eta_0\eta_1)/d\). Different symbols lose the last term. For one active and no other visit the result is \(1/d\).

## Limits

Negative endpoint coefficients matter. Baseline extraction fails at zero and loses its positive interpretation below zero. Condition on a fixed path before averaging and account for any bias in its weight. In the second paper a primitive vector selects a line among \(p+1\), changing the price from \(1/p\). Uniform and independent lines in the replacement model require a separate arithmetic error estimate. See also [birth rank](birth-rank.md) for enforcing distinct births.

## Tried on

- Yang–Mills (2026-12-26, ARGUED, failed for naive link hits). A repeated link integral could use this rule only for exact color tests. Two nonorthogonal matrix coefficients already give overlap rather than equality. A basis expansion would have to pay for recoupling, and the identity itself is abelian-compatible.
- Chowla correlations (2026-12-26, ARGUED, untested). Use to retain congruence information when a prime leaves and reenters a marked walk. A path-dependent modulus without a uniform root replacement breaks the argument.
