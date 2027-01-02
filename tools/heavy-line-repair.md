---
name: Capped covering by reserving heavy lines
does: Finishes a partial transversal in a linear hypergraph without violating any load cap.
use_when: Few edges are empty and nearly full edges are sparse through each point.
kind: construction
field: Finite geometry
status: proved
checked: Codex checked the exclusion count, potential increment and strict threshold.
source: https://github.com/jrusakie/erdos-1159/blob/f7e329a5fd51341bcd0687097e6009bf3b8f4945/1159.pdf pp. 7–8, Lemma 6
found: 2026-12-26
---

## Statement

**PROVED** Let \(S\) be a set of points on a finite system of \(N\) lines meeting pairwise in at most one point. Its loads are at most an integer \(b\ge1\), at most \(h\) lines are empty, and each point lies on at most \(w\) lines with initial load \(>b-d\). Suppose \(m,\tau,d\) are positive integers with \(m\le N,\ 3h\tau\le m,\ 2N<\tau^d\). Every empty line must have at least \(m+hw\) points on no full line. Then at most \(h\) additions suffice to give every line load in \([1,b]\).

## Why it works

**CHECKED** Track added points \(U\) by \(\Phi=\sum_J\tau^{|J\cap U|}\). On a still empty line exclude points on initially heavy lines used by earlier additions. This costs at most \(iw\) after \(i\) additions. Price each of \(m\) surviving eligible points by the sum of incident terms. Their total price is at most \(\Phi+m\) since the empty line contributes one each and every other line at most once. While \(\Phi\le2N\), the cheapest choice increases it by at most \(3\tau N/m\). Induction keeps \(\Phi\le2N<\tau^d\). Heavy lines receive at most one addition, full ones none, and every other line receives fewer than \(d\).

## Limits

Large codegrees invalidate both counts. The reserve is per empty line, not an average. I did not check the probabilistic construction of the reserve in full.

## Tried on

- Erdős 1159 (2026-12-26) — PROVED deterministic last step in §8.
- Yang–Mills (2026-12-26) — ARGUED no direct use. An auxiliary bounded-load cover would be group blind.
