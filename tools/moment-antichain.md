---
name: Many coordinate increases from equal moments
does: Pack a grid so every directed pair strictly increases in at least a prescribed number of coordinates.
use_when: A rank encoding must tolerate several unusable coordinates in either orientation.
kind: construction
field: Extremal combinatorics
status: proved
checked: Assistant checked the sign polynomial and the pigeonhole constant
source: https://arxiv.org/pdf/2612.37026 Lemma 6.2 p. 24, application §6.1 p. 25
found: 2026-12-29
---

## Statement

PROVED. Given integers \(Q\ge2S\ge2,\ n\ge1\), there is \(X\subseteq\{0,\dots,n-1\}^Q\) with
\[
 |X|\ge n^{Q-2S+1}\prod_{j=0}^{2S-2}\Big(\sum_{i=1}^Q i^j\Big)^{-1}
\]
such that every distinct \(x,y\in X\) have at least \(S\) coordinates with \(y_i>x_i\) and at least \(S\) with \(y_i<x_i\).

## Why it works

CHECKED. Take the largest fiber of all integer sums \(\sum i^j x_i\) in the stated range. Each has at most \(n\sum i^j\) values. The difference \(z=y-x\) has both signs and annihilates every polynomial of degree at most \(2S-2\) evaluated at the coordinate indices. If the positive set \(I\) has size below \(S\), the polynomial \(\prod_{i\in I}(t-i)^2\) has permitted degree and strictly negative pairing with \(z\). Reverse the signs for the other direction.

## Limits

ARGUED. The constant is poor for growing \(Q,S\). It guarantees a count of changes, not their size. For \(S=1\) this is just a constant-sum layer.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct use. Equal low moments force crossings of signed differences without controlling the positive weighted spectral tail.
- Color-avoiding monotone paths (2026-12-29) — PROVED, used in §6.1 to replace a proper shift coloring by vectors permitting multiple increasing color choices.
