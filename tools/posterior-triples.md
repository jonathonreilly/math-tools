---
name: Sharp posterior covariance factor from three rows
does: Compute the uniform covariance loss or amplification under a finite observation channel.
use_when: Both test functions increase along the same latent order.
kind: comparison
field: Probability and causal inference
status: proved
checked: CHECKED by Codex by expanding two thresholds and testing support holes
source: https://hexagonmath.org/2612.09587v1 pp. 2–5 and 7, Theorems 1 and 8
found: 2026-12-28
---

## Statement

**PROVED** (covariance form). Draw \(U\) on \(1,\ldots,k\) with full support and observe \(C\) by a finite stochastic matrix \(K\). For nondecreasing real \(f,g\), the least nonnegative uniform factor in
\[
0\le E\operatorname{Cov}(f(U),g(U)\mid C)\le \rho\operatorname{Cov}(f(U),g(U))
\]
is \(\max_{i\le j\le h,\ i<h}\sum_c K_{ic}K_{hc}/K_{jc}\). Zero numerator contributes zero, positive over zero gives infinity, empty maximum gives zero. For \(m\ge1\) independent reports conditional on the same \(U\), it is \(\rho^m\).

## Why it works

**PROVED.** Decompose both functions into positive sums of upper thresholds plus constants. Their two cuts give consecutive blocks of masses \(a,b,d\) with report laws \(A,B,D\). The ratio becomes \(\sum_{AD>0}AD/(aA+bB+dD)\) entrywise. Convexity of the reciprocal gives three terms. For the middle term expand the two outer mixtures and apply convexity inside \(B\). For the first use that the last low row supports every overlapping column when the maximum is finite. Its endpoint triple bounds the corresponding mass of \(D\). Use the first high row symmetrically.

**CHECKED.** The two threshold covariances before and after observation are products of the low and high masses. Cut just after \(i\) and before \(h\), weight \(j\) by one, other endpoints by \(\epsilon\), remaining rows by \(\epsilon^2\), then normalize. Each summand with positive endpoint numerator tends to its triple value or diverges. Products factor columnwise.

## Limits

Full support of every row forces at least one via endpoint triples, even for informative reports. A column with a hole between two positives gives no finite factor. This is worst-case over priors. I did not check the fixed-population rates.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — Failed as a uniform contraction for strictly positive finite channel discretizations of Wilson observations by the endpoint test. No common scalar ordering of gauge observables is supplied either.
