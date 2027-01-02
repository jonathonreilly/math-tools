---
name: Dyadic factorization of label-dependent intervals
does: Control a square sum over arbitrary disjoint intervals in each label class from one bilinear kernel bound.
use_when: A column is monotone in row index but each class chooses different endpoints.
kind: bound
field: Harmonic analysis of finite group labels
status: proved
checked: CHECKED by Codex by factoring the kernel at one size and counting the column norm
source: https://hexagonmath.org/2612.09498v1 §4 Proposition 4.2 and §5 Lemma 5.1, pp. 8–9
found: 2026-12-29
---

## Statement

PROVED inside Lemma 5.1, abstracted here. Take \(N=2^k\) rows, finitely many columns l, a finite group G partitioned into classes C, and real \(n_{il}\) monotone in i for each l. Let T be a complex linear functional on arrays indexed by \((i,c;l,c')\) with \(c,c'\in G\). Suppose \(|T(\langle U_{ic},V_{lc'}\rangle)|\le B\) for arbitrary finite-dimensional vectors of norms at most one. For any disjoint intervals \(I_{Cj}\) within each C (lists may differ), set \(Z_{Cj}=T({\bf1}_{c^{-1}c'\in C}{\bf1}_{n_{il}\in I_{Cj}})\). Then
\[
 (\sum_{C,j}|Z_{Cj}|^2/|C|)^{1/2}\le \sqrt2(k+1)B.
\]

## Why it works

Dualize against weights u of square sum one. For each column split each interval's consecutive rows into maximal dyadic blocks. At any fixed size at most two blocks occur per interval since a larger parent must cross an end. Give a row basis vector indexed by its block and c. In a column vector insert \(u_{Cj}/\sqrt{|C|}\) at the selected blocks for each c with \(c^{-1}c'\in C\), conjugating as needed. No collision within a class. Exactly \(|C|\) choices of c give this class, so squared column norm is at most two. Sum over sizes. In the paper a fine logarithmic grid with rounding error below 1/3 identifies actual prime powers even at endpoints.

## Limits

Dimension and number of intervals cost nothing extra. Resolution costs \(k+1\). The arithmetic comparison feeding the vector bound relies on CITED inputs. I did not rederive them or the full prime estimates.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. Open only as bookkeeping for spin or energy windows. Test whether an existing vector estimate survives the logarithmic grid cost. A constant bound alone gives a growing loss when the mesh sets N. SU(2) spins also lack the finite-group difference labels used here.
