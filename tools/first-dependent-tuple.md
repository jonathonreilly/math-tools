---
name: "Poisson limits from the first inadmissible extension"
does: "Control counts of admissible tuples and just their first rejected extensions to obtain a Poisson law in total variation."
use_when: "Typical tuples have additive costs but a large dependent configuration can destroy high factorial moments."
kind: counting
field: "Probabilistic combinatorics in arithmetic statistics"
status: proved
checked: "CHECKED by Codex. Gave a second proof by uniform integrability and an example with divergent fourth factorial moment. The arithmetic equidistribution inputs were not checked."
source: "https://hexagonmath.org/2612.07214v1 Vol. IV §13, critical Poisson law, (ST7)–(ST10) and conclusion"
found: 2026-12-28
---

## Statement

**PROVED** in the direct-sum setting. **CHECKED** general form. Let \(N_n\) count a finite random set. Among its ordered tuples of distinct elements take a prefix-closed family containing the empty tuple and all singletons. Write \(I_m\) for the number of admissible \(m\)-tuples, \(I_0=1\), \(I_1=N_n\), and
\[
 D_m=(N_n-m)I_m-I_{m+1}.
\]
Suppose for every fixed \(m\ge1\), \(\mathbb E I_m\to\mu^m\) and \(\mathbb E D_m\to0\) for \(0\le\mu<\infty\). Then \(N_n\) tends to \({\rm Poisson}(\mu)\) in total variation. With probability tending to one, every tuple is admissible.

## Why it works

**PROVED.** In the paper admissibility means that the selected subspaces form a direct sum. Write \(G_m(z)=\mathbb E[I_m z^{N_n-m}]\), omitting zero terms. On \([0,1]\), \(0\le G'_m-G_{m+1}\le\mathbb E D_m\). Integrate back from one repeatedly. At fixed truncation order \(r\) the limiting remainder is bounded by \(\mu^r(1-z)^r/r!\).

**CHECKED, different argument.** The first moments give tightness of \(N_n\). On \(N_n\le K\) any rejection produces a positive \(D_m\) for some \(m<K\). Thus the rejection probability tends to zero by truncating \(N_n\) first. Moreover
\[
 \mathbb E[N_n I_m]=m\mathbb E I_m+\mathbb E I_{m+1}+\mathbb E D_m=O_m(1).
\]
Along any subsequence with a distributional limit \(N\), truncate at \(K\). On that event \(I_m\) agrees with the falling factorial except with vanishing probability and both are bounded by \(K^m\). The omitted expectation of \(I_m\) is \(O_m(1/K)\). Hence \(\mathbb E(N)_m=\mu^m\). Summing the binomial expansion by monotone convergence gives \(\mathbb E(1+t)^N=e^{\mu t}\) for \(t\ge0\). Uniqueness and tightness on the integers give total variation.

## Limits

**CHECKED.** One cannot conclude convergence of the original high moments. With probability \(n^{-3}\) take \(n\) points and reject all pairs and longer tuples. Otherwise take a Poisson sample with all tuples allowed. The extra first rejection cost is \(O(1/n)\) while the fourth falling factorial has diverging expectation. This also explains why removing a conditioning event of probability \(1-o(1)\) is safe for the law alone.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED, untested.** A possible test for rare disconnected defects if a positive polymer model is available. Compute the mean of overlapping successful pairs before counting larger collections. A nonvanishing first rejection count blocks this argument. Even a Poisson limit does not control an unbounded partition-function weight without a separate tail estimate.
