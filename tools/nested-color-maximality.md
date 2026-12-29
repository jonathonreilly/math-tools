---
name: Nested maximal classes in a coloring
does: Restrict an exact coloring search to a descending chain of independent sets maximal in successive residual graphs.
use_when: Large color classes belong to a short orbit list but arbitrary smaller packings are numerous.
kind: counting
field: Graph coloring and designs
status: proved
checked: CHECKED the exchange and residual maximality for arbitrary finite graphs by hand.
source: https://doi.org/10.5281/zenodo.25651404 complete proof pp. 2, 5, Lemmas 6–7 and 10–11
found: 2026-12-26
---

## Statement

PROVED in a Johnson graph. CHECKED generalization. If a finite graph admits a proper coloring with at most \(q\) colors, choose one maximizing \(\sum |C|^2\), allowing empty classes, and sort classes by decreasing size. Each \(C_i\) is maximal independent after deletion of the earlier classes. Every vertex addable to \(C_i\) in the full graph belongs to a strictly larger class. Consequently if every maximal independent extension of \(C_i\) has size \(b\), the \(b-|C_i|\) added vertices all lie in earlier classes.

## Why it works

Moving an addable vertex from \(D\) to \(C\) changes the objective by \(2(|C|-|D|+1)\). Nonpositivity gives the strict ordering. In \(J(10,4)\) vertices are four-subsets adjacent at intersection three. If a first class covers every triple, an extendible second class with at least 27 blocks must, given the paper's computational exclusions at 28 and 29, complete to 30 using only the first class. Its deficit becomes an intersection number.

## Limits

Maximal does not imply maximum. Stabilize all earlier classes before taking orbits. This proves the reduction, without the computer classification, full SAT proof or a chromatic-number claim here.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No use seen. Maximizing a convex class statistic need not preserve the partition sum.
- Chromatic numbers of Johnson graphs (2026-12-26). ARGUED, open for other parameters. Test whether almost full designs have few residual orbits before enumerating colorings.
