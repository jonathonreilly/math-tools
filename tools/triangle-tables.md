---
name: Parsimonious triangle table identification
does: Compresses many named Boolean tables into one response per pair of addresses without extra satisfying assignments.
use_when: Three responses share endpoint tags, so an independent table index on each side is unavailable.
kind: logic
field: Computational complexity
status: proved
checked: Prefix induction and uniqueness of intermediate tables by Codex (hand check)
source: https://hexagonmath.org/2612.05807v1 §4.2, Lemma 4.2, pp. 17–18
found: 2026-12-22
---

## Statement

PROVED. Take three independent $n$-bit universal addresses $X,Y,Z$. Boolean functions are named on the sides $XY,YZ,ZX$. Each CNF clause uses at most one table per side evaluated on that side's addresses, optionally guarded by specified address bits. In polynomial time, with $O(\log N)$ extra universal bits at **each** endpoint for explicit size $N$ including $n$, one can replace these by exactly three functions on pairs of equally extended addresses. Satisfying table assignments and response triples correspond bijectively.

## Why it works

PROVED. Reserve low tags of levels $0,\ldots,n-1$ and give all others level $n$. Give every clause a fresh high triangle and each name a reference edge. Every edge touching a low tag and each designated comparison edge must compare the first $t$ bits, $t$ the smaller level. Force true at zero, forbid true at any mismatch, and force true when both edges to a third tag at level $t-1$ hold and bit $t$ agrees.

CHECKED. If the prefixes agree, the universal third address can match the shorter prefix, forcing the desired response independently of that address. To change one endpoint tag of $XY$ with $Y$ fixed, use a fresh $Z$ tag, compare $Z=X$ to each old and new endpoint and on equality identify each table with the same $YZ$ table. Every intermediate entry is forced by some $X=Z$. Change the other endpoint next. Pin unused high edges to zero.

## Limits

Use fresh auxiliary tags and a consistent order of endpoint changes to prevent collisions. I did not check every reduction to the guarded format.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. This preserves counts of satisfying Boolean functions with exact equality constraints.
