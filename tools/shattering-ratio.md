---
name: Small diameter from weighted shattering
does: Extracts a tight subclass retaining half a counting potential even under later changes of coordinate costs.
use_when: A binary family must be clustered repeatedly under different weighted Hamming distances.
kind: counting
field: Learning theory
status: proved
checked: Codex checked the concavity inequality, charging rule and weight update
source: https://arxiv.org/pdf/2612.37345 v2 §2.1 Lemmas 9–10, PDF pp. 15–17
found: 2026-12-29
---

## Statement

PROVED. For a finite set \(X\), nonempty \(A\subseteq\{0,1\}^X\) of VC dimension at most \(d\ge1\) and nonnegative weights \(w\), let
\(Z_w(A)=\sum_S\prod_{x\in S}w(x)\)
over sets on which all binary patterns occur, including the empty set. Put \(R_w(A)=|A|/Z_w(A)^3\). Some nonempty \(B\subseteq A\) has diameter at most \(4d\) for the sum of weights on differing coordinates and \(R_w(B)\ge R_w(A)/2\). For any \(v\ge0,\ \gamma\ge1\), \(Z_{\gamma(w+v)}(B)\le\gamma^d e^{\sum v(x)}Z_w(B)\).

## Why it works

CHECKED. Maximize \(R_w\) over nonempty subclasses, say at \(F\). Each fiber of fraction \(p\) has \(Z\) at least \(p^{1/3}Z_w(F)\). For minority fraction \(p\le1/2\), the two cube roots sum to at least \(1+p\) by concavity and the two endpoint values. Hence at least \(pZ_w(F)\) is counted twice. Append the splitting coordinate to each doubly shattered set. Multiplying by its weight and summing over coordinates charges each shattered set at most \(d\) times. Expected distance to the majority vote is at most \(d\), so half the class lies within \(2d\). The denominator cannot grow on restriction. For the weight update expand each monomial, retain its shattered old part and bound the other choices by \(\prod(1+v(x))\).

## Limits

ARGUED. Half the ratio need not mean half of \(A\). The radius is measured in the given weights. I did not check every subsequent joining and selection step.

## Tried on

- ARGUED · Yang–Mills (2026-12-29), no use seen. Independent local variations shatter growing sets of disjoint plaquette threshold tests, so a fixed VC budget would require a restricted family.
