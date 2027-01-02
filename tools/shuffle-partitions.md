---
name: Eliminating intermediate partitions of repeated reads
does: Compute the information rate after pooling by matching a worst-partition score to two different shuffles.
use_when: Shuffled noisy copies can come from any partition into common sources.
kind: comparison
field: Information theory
status: proved
checked: Assistant checked the chord coefficients, tuple normalization and the need to choose the shuffle within each class
source: https://arxiv.org/pdf/2612.36958 §§2–3 Thm 1 pp. 3–4 and §4.2 (24)–(28), §§4.4–4.5 pp. 8–13
found: 2026-12-29
---

## Statement

PROVED. A file is encoded into \(M\) rows of length \(L\) over a finite alphabet. Each row independently has \(N\) reads, independent of the input, with fixed common distribution \(p_j=\Pr(N=j)\) on nonnegative integers and finite mean. Conditional on the array and counts, reads are independent uses of a common memoryless channel \(W^{\otimes L}\) with countable output alphabet. Take \(M,L\to\infty,\ (\log_2 M)/L\to r\in[0,\infty)\). Under uniformly chosen messages and vanishing average error the capacity in bits per written symbol is
\[
 \max_P\sum_{j\ge1}p_j\min\{[u_j(P)-r]_+,\ j[u_1(P)-r]_+\}
\]
if only the multiset of reads is observed. Here \(u_j=I(X;Y_1,\ldots,Y_j)\) for \(X\sim P\) and conditionally independent \(W\)-outputs given \(X\). Retaining same-row grouping but losing row order deletes the second term of the minimum. The same capacities hold for \(\lfloor\lambda M\rfloor\) independent uniform row draws for fixed \(\lambda>0\) with \(p_j\) the Poisson probabilities of mean \(\lambda\).

## Why it works

CHECKED. For \(j\) reads under one true source, use a denominator maximizing \(M^{|\pi|}\prod_{C\in\pi}Q_{|C|}(y_C)\) over all source partitions. Here \(Q_s\) is the unconditional joint law of \(s\) reads of a random row with independent \(P\) letters. The conditional likelihood in the numerator factors over every partition. Its log ratio per symbol tends for fixed \(j\) to the minimum of \(\sum_C (u_{|C|}-r)\). Successive increments of \(u_j\) decrease since their difference is the conditional mutual information of two successive reads given the earlier ones. For \(j>1\) and a partition into \(k\) blocks the chord through \(1,j\) gives the lower bound
\[
 \frac{j-k}{j-1}(u_j-r)+\frac{k-1}{j-1}j(u_1-r).
\]
The two endpoints are attained by the intact tuple and all singletons.

PROVED. For each candidate row sum those ratios over tuples of distinct occurrences of bounded size, adding 1. Divide by the same sum with \(Q_j\) replacing the conditional numerator. The product over rows has mean one on an independent false codeword even with overlapping tuples. For the true codeword, [disjoint deletion](disjoint-deletion.md) bounds the normalization after dropping a small fraction of rows. Average over retained submultisets to hide the true origins. On at most \(M\sqrt L\) reads, paying one bit per occurrence costs \(o(ML)\). Truncate counts first, then take the truncation to infinity.

PROVED. In reverse, reveal counts and empirical row types. Within each bounded-count type class the pool is obtained either by shuffling intact tuples or by independently shuffling each of the \(j\) rounds. Apply [short-list clipping](shuffle-clipping.md) respectively once for the tuple channel or \(j\) times for the single channel. The choice can depend on type and count, so take the minimum before averaging. With \(n_C\) rows per class and cutoff \(K\), the replacement of \(\log n_C\) by \(\log M\) costs at most \(KM\log_2(1+K(L+1)^{|\mathcal X|})\) bits, by class entropy. Encoding precedes sampling, giving one optimization over input law. Conditioning independent Poisson counts on their total costs only a polynomial factor in the exponential deviation bounds.

## Limits

ARGUED. The chord may fail for nonidentical read channels. Fixed count cutoff, finite input alphabet and noise independence are used at different steps. I checked the minimization and main score mechanism, without a full audit of uniform error exponents or general count extensions.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct use. Overlapping seam observations have no established conditional independence given one source. Test that before using concavity to discard intermediate replica partitions.
