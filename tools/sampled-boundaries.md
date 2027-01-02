---
name: Decimation rigidity from two run periods
does: Recover a bi-infinite concatenation exactly from a single arithmetic progression.
use_when: Interfaces are well separated and run lengths are multiples of two coprime periods.
kind: rigidity
field: Symbolic dynamics
status: proved
checked: Assistant checked window endpoints and the two congruences by hand
source: https://arxiv.org/pdf/2612.36957 §§3–4 pp. 3–5, proof of Thm 1.1
found: 2026-12-29
---

## Statement

PROVED (fixed-level lemma extracted from the proof). Fix two nonconstant primitive words of lengths \(a,b\) and stride \(n\ge1\), with \(a,b,n\) pairwise coprime. Put \(L=n(a+b)<ab\). Consider bi-infinite words tiled by whole copies, with each maximal run of one type longer than \(4L\) in symbols. Assume switches extend arbitrarily far both ways. Samples in any fixed coset of \(n\mathbb Z\) determine the word and all switches uniquely.

PROVED (construction). Start at 100 and 10. At level \(i\ge1\) write \(N=i(a+b)\). Make two next words \(v^Nu^mv^{N+r}\) of distinct prime lengths \(p>(2N+a)b+iNa\) by taking \(0\le r<a\) with \((2N+r)b\equiv p\bmod a\), then \(m=(p-(2N+r)b)/a\). The intersection of the nested spaces of arbitrary two-sided tilings is infinite, minimal for every shift power \(n\ge1\), and injectively sampled for each such \(n\).

## Why it works

CHECKED. Any common single-run window of length \(L\) gives \(a+b\) samples. Different types force period \(bn\) modulo \(a\) by comparing the first \(a\) samples with those \(b\) steps later, forcing constancy. Equal types determine phase by primitivity. At a switch \(t\), windows on either side force a switch \(s\) strictly within \(L\). Compare on \([t-2L,t-L)\) and \([t+L,t+2L)\). Whole copies give \(s-t\) divisible by both periods, hence zero. Reverse the roles to exclude extra switches.

ARGUED. All adjacent pairs occur at each next level. Compactness gives a point, unbounded primitive squares rule out a common period, and \(n\) consecutive high-level copies visit every residue for any fixed factor. For each fixed stride the inequalities eventually hold.

## Limits

CITED. The paper reports Lean formalization. I did not replay it. Partial copies at interfaces lose one congruence and noncoprime sampling can hide phases.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, failed for literal decimation. Even fixing sampled links leaves local plaquette fluctuations between them at finite coupling.
