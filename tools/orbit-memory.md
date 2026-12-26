---
name: Storage from a doubly transitive query action
does: Lower-bound randomized memory for predicting a coarsened image under a later permutation.
use_when: Queries mix every ordered pair uniformly, yet only a few possibly unequal output classes are visible.
kind: bound
field: Kempe reconfiguration and communication complexity
status: proved
checked: CHECKED by Codex by sampling two distinct images without replacement and centering the output vector
source: https://hexagonmath.org/2612.08294v1 §3, randomized storage and unequal output fibres
found: 2026-12-26
---

## Statement

PROVED in the orbit setting, here stated for its actual sampling hypothesis. There are \(M\) inputs, later queries acting by permutations, and a distribution on allowed queries of one announced length taking every pair of distinct inputs uniformly to ordered distinct images. Let \(f\) have \(s\ge2\) outputs of positive proportions \(a_j\). An encoder sees the input first and retains at most \(K\) possible messages. A decoder sees the message and query, with independent private coins and input-independent, query-independent public coins allowed. No further access to the input. If the probability of predicting \(f(g i)\) is at least \(\rho\ge1/s\) on **each** input-query pair, then
\[
 K\ge1+(M-1)\frac{s^2}{\sum_j 1/a_j}
          \left(\frac{s\rho-1}{s-1}\right)^2.
\]

## Why it works

Take a uniform input, then an independent random query. Weight a correct guess by \(1/(s a_{f(gi)})\), of mean one before scoring. Given message and public coins let \(p\) be the input posterior. Set \(v_j=\sum_{i:f(gi)=j}p_i/a_j\). The best weighted success is \(\max v_j/s\). Sampling without replacement gives mean one and covariance \(t(\delta_{jk}/a_j-1)\), where \(t=(M\sum p_i^2-1)/(M-1)\). Project off constants and use Cauchy with a centered coordinate vector.

## Limits

CHECKED. The projected covariance trace is \(t(s-1)\sum_j1/a_j\,/s\). Also \(E\sum p_i^2\le E\max p_i\le K/M\) by summing the largest encoding probability per message. Jensen gives the claim. Equal fibres remove the prefactor \(s^2/\sum1/a_j\). Unweighted average success alone cannot justify reweighting. The Kempe action theorem is CITED, not rechecked.

## Tried on

- Yang–Mills (2026-12-26) — Gauge transformations preserve gauge-invariant labels and lack the required pair action. No use identified.
