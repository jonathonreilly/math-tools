---
name: Exact sampling by witness-size envelopes
does: Characterize simulable countable laws using an unknown-size uniform source and fair bits.
use_when: Every feasible output has a computable polynomial probability floor after one witnessing size.
kind: construction
field: Computable probability
status: proved
checked: CHECKED by Codex the diagonal recursion, its nonnegativity and the continuation tail.
source: https://arxiv.org/abs/2612.39867 §3 Theorems 1, 6, 9 and 10, pp. 9–17
found: 2026-12-26
---

## Statement

PROVED. Given independent draws from \(n\) opaque labels with equality tests, independent fair bits and known \(n\ge a\ge1\) (only \(a\) supplied), consider laws \(\rho_n\) on nonnegative integers with uniformly computable masses. A single exact almost surely halting sampler exists iff there is a partial computable nonnegative integer \(B(w,x)\) defined exactly for \(w\ge a,\rho_w(x)>0\) such that
\(\rho_n(x)\ge n^{-B(w,x)}\) for \(n\ge\max(2,w)\).

## Why it works

A finite returning transcript at size \(w\) also runs at larger sizes. Dovetail executions until one is found. A specified realization with \(d\) draws and \(b\) bits costs at least \(n^{-(d+b)}\).

CHECKED. First handle finite effectively listed nested supports and per-label exponents \(F_x\). Collect \(a\) distinct labels. At \(m\) distinct stop after \(m^2(1+\max_{\mathrm{supp}\rho_m} F_x)\) consecutive old labels, restarting when a new one arrives. For hypothetical size \(r\) compute \(q_r(j)=(j/r)^{j^2(1+\max F)}\) using the maximum at \(j\), and \(l_r(j)=q_r(j)\prod_{a\le i<j}(1-q_r(i))\). Recursively sample at stop size \(m\) from
\[
 p_m=(\rho_m-\sum_{a\le j<m}l_m(j)p_j)/l_m(m).
\]
The denominator is positive. For \(m>j\), \((m/j)^{j^2}\ge m\) by Bernoulli twice, so each earlier correction at \(x\) is at most \(m^{-1-F_x}\). The residual is nonnegative and masses normalize. Use fair-bit comparisons with computable cumulative probabilities.

For countable support dovetail \(B\) on growing finite rectangles for \(s\) steps at stage \(s\). Activate outcomes with a completed witness \(w\le n\). Allocate half each active residual, divide by total residual before the stage, and send the balance to continuation. This is a finite law with known support at hypothetical sizes, exponents \(s+B(w,x)\) using the least completed witness and 1 for continuation. Total residual is at least \(2^{-s}\) after stage \(s\), yet tends to zero since every finite subset of positive masses eventually halves repeatedly.

## Limits

The construction gives no uniform expected time. An outcome such as zero successes at fixed binomial success probability strictly between zero and one decays exponentially, contradicting the floor.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No direct use for the interacting continuous gauge measure.
