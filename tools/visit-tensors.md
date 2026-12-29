---
name: Collision-weighted estimation of all word laws
does: Estimates a mixture of repeated observations at all orders with one dimension-free squared error budget.
use_when: Uniformly sampled group labels are observed but most groups have very few visits.
kind: concentration
field: Statistical testing
status: proved
checked: CHECKED by Codex — rederived the multinomial covariance and the geometric sum.
source: https://hexagonmath.org/2612.09638v1 §2, estimating word laws and converse
found: 2026-12-28
---

## Statement

PROVED (estimation argument in §2, stated here for any finite alphabet, which the proof permits). Observe $16n$ independent records, each with uniform label $i$ among $K$ and conditional symbol distribution $p_i$. Let $1\le n\le K$ be integers. Put $M_r=K^{-1}\sum_i p_i^{\otimes r}$ for $1\le r\le n$. There are unbiased estimates with
$$ E\sum_{r=1}^n K(n/(rK))^r\|\widehat M_r-M_r\|_2^2<2. $$
Hence two sets of possible moment lists at weighted distance at least 32 are distinguished by thresholding distance to the first at 16, with each error at most $2/256$.

## Why it works

For order $r$ split the first $rm$ records into $r$ batches of size $m=\lfloor16n/r\rfloor$. Use $Z_{bi}$ equal to the vector of counts for group $i$ in batch $b$, multiplied by $K/m$. Average $\bigotimes_b Z_{bi}$ over groups. CHECKED. Two different labels in the same symbol slot have product expectation $(1-1/m)p_i(a)p_j(a)$, so each word has nonpositive cross-label covariance. The diagonal second moment per batch is $K/m+(1-1/m)\|p_i\|^2$. After weighting, sum at most $\sum_{r\ge1}(1/r+1/15)^r<2$ by bounding the tail from 2 by a geometric series of ratio $17/30$. Reuse records across orders. Apply Markov's inequality and the triangle inequality.

## Limits

The statistic can be enormous. Counting symbol multiplicities compresses symmetric tensors. The paper's matching lower bound uses priors on tables and its four-order reduction needs the special binary model. I did not verify all rate regimes.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No use for a proof. Translated boxes under a single Gibbs sample generally violate independence, and the sampling error would not certify a cutoff-uniform inequality.
