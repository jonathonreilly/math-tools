---
name: Coprime clocks before decoding repeated words
does: Force long repeats onto a sparse arithmetic progression of shifts and count controls with infinite continuations.
use_when: A periodic register schedule has protected symbols and optional swaps whose recent history can be recovered.
kind: construction
field: Combinatorics on words
status: proved
checked: CHECKED the shift intersection, lost-row argument and passage to extendible prefixes. Short-arm enumeration not replayed.
source: https://hexagonmath.org/2612.08119v1 §§2–3, especially the two clocks and prefix count
found: 2026-12-26
---

## Statement

PROVED in the paper’s register construction. CHECKED reusable implication. Fix positive integers \(m,B,F\) with \(F\ge5m\). Suppose a map from infinite binary controls to output words has these properties.

1. Each \(uB\)-prefix determines the first \(uF\) bits.
2. Any forbidden pattern implies equal control factors of length \(4mt\) at spacing \(20tF\) for some integer \(t\ge1\).
3. The class of infinite outputs avoiding the forbidden patterns, enlarged to all allowed words if necessary, is closed under taking suffixes.

Then the number of extendible allowed length-\(n\) prefixes is at least \((2-2^{-m})^{nF/B}\). In 08119 take \(k\ge22,\ L=k-1,\ c=k-\lfloor k/3\rfloor,\ m=\lfloor(k-4)/6\rfloor-2,\ B=cL,\ F=m(c-\lceil c/6\rceil-7)\). Avoid direct or reversed disjoint equal-length arms of length \(a\) with start spacing \(p<(k-2)a\), and all reversed matches of length 12.

## Why it works

Fixed letters pin the column and row phase. A stationary register swapping once with each of \(h-1\) reserved mobile partners per block rotates \(h\) distinct letters. A repeated arm seeing both columns for \(h=4,5\) has block shift divisible by 20. One-block matches meet at least one clock. After discarding one row, every data letter can be compared with the previous row to recover its swap bit. At spacing \(20tB\) the remaining arm covers over \(12t\) rows, and each site reads at least once per three visits.

CHECKED. If \(N_n\) counts finite controls avoiding the specified pairs, delete the terminal copy of each new violation. The retained earlier copy forces it. The loss relative to \(N_{n-1}\) is bounded inductively by \(\sum_{t\ge1}\beta^{1-4mt}=\beta/(\beta^{4m}-1)\le2^{-m}\) with \(\beta=2-2^{-m}\). For fixed \(b\), nonextendible \(b\)-prefixes have a common extension bound by finite branching. Beyond it choose \(R\). If \(E_b\) counts extendible ones then \(\beta^{ub+R}\le E_b^u2^R\) by cutting into \(b\)-blocks with that much lookahead. Let \(u\to\infty\), then decode and use submultiplicativity at \(nB\).

## Limits

Clocks only exclude shifts when visible. Short matches need a separate proof. A count of locally valid prefixes alone does not certify the decoding of infinite outputs.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. The two independent finite periods have no counterpart forced by periodic Wilson weights.
