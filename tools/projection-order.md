---
name: Detecting the first active order from subset averages
does: Estimate a multiplier bootstrap normalization from symmetric kernel evaluations alone.
use_when: Independent randomness lives on subsets and some low-order effects vanish.
kind: computation-to-proof
field: Asymptotic statistics
status: proved
checked: CHECKED by Codex the fixed-kernel selection step using overlap of two random completions.
source: https://arxiv.org/abs/2612.39910 §5.3 equations 39–41, Proposition 5.16 and Corollary 5.18, proofs §6
found: 2026-12-26
---

## Statement

PROVED (fixed-kernel case). Fix \(k\) and mutually independent variables \(X_S\) for nonempty subsets of \([n]\) of size at most \(k\), with law depending only on size and fixed in \(n\). Let \(Y_K\) for \(|K|=k\) be evaluations of the same relabeling-invariant real centered square-integrable kernel of the \(X_S,\ S\subseteq K\), with positive variance. Let \(q(B)\) be its conditional mean given variables indexed inside \(B\subseteq K\), and \(q^0(I)=\sum_{B\subseteq I}(-1)^{|I|-|B|}q(B)\). Let \(m\) be the first positive size with \(E[(q^0(I))^2]>0\).

Replace \(q(B)\) by the average of \(Y_K\) over all \(K\supseteq B\), obtaining \(\hat q^0\). Pick the first \(j\) with
\[
 \frac{\sum_{|I|=j}|\hat q^0(I)|^2}{j!(k-j)!^2\binom nj}>\tau_n,\qquad
 \tau_n\to0,\quad n\tau_n\to\infty ,
\]
defaulting to \(k\). Then \(P(\hat m=m)\to1\). For independent iid mean-zero unit-variance multipliers \(\xi_i\), the conditional law of
\[
 n^{j/2-k}\binom{n-j}{k-j}\sum_{|I|=j}\hat q^0(I)\prod_{i\in I}\xi_i,\qquad j=\hat m,
\]
approximates the law of \(n^{m/2-k}\sum_KY_K\) in bounded Lipschitz distance in probability.

## Why it works

CHECKED. Two independent random completions of \(B\) intersect outside \(B\) with probability at most \((k-|B|)^2/(n-|B|)\) for \(n>k\). Otherwise the residuals are conditionally independent and centered. Cauchy–Schwarz gives mean squared error \(O(1/n)\), also after the finite alternating sum. Markov excludes all lower orders. The average true square at order \(m\) converges to its positive mean by truncation and disjoint-set independence. On the correct selection event one can use the fixed-order multiplier theorem.

## Limits

The last bootstrap theorem is a paper input here, not independently proved. Fixed-order bounds can grow rapidly with \(k\). For varying kernels the selected normalization may differ from the first literally nonzero projection.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No use seen for correlated lattice data without an independent subset representation.
