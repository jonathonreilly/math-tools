---
name: Two-bit certificates without a terminating search
does: Separates finite local witnesses, countable decision trees and finite menus in a single comparison problem.
use_when: A boundary case requires equality and each query tests one coordinate at a chosen real threshold.
kind: counterexample
field: Decision theory
status: proved
checked: CHECKED by Codex by lowering one coordinate on each finite transcript and by the dense-search construction.
source: https://doi.org/10.5281/zenodo.25652938 pp. 8–10 main theorem and search criterion, p. 12 name obstruction
found: 2026-12-26
---

## Statement

PROVED. Let \(E\subset(0.2,0.3)\), \(M(x)=0.5-x\). Accept parameters \(x,z\ge0.2\) with either \(x+z<0.5\) (negative) or \(x\in E,z=M(x)\) (positive). Reports \(u,v\) vary independently in \([x,x+0.2],[z,z+0.2]\) for positives, \([x-0.2,x],[z-0.2,z]\) for negatives. A query tests \(q\le u\) or \(q\le v\) for one stored report. Every report has a certificate of at most two answers. A finite shared threshold set \(D\) works iff it contains \(E\cup M(E)\). A deterministic binary decision tree halting on every report exists iff \(E\) is countable.

## Why it works

CHECKED. Two yes answers at \(q,M(q)\) certify \(u+v\ge0.5\). Two no answers certify the opposite. A positive has \(q=x\), while a negative allows any \(u<q<0.5-v\). For countable \(E\), enumerate it interleaved with rationals and stop at agreement.

At the exact report \((x,M(x))\), any finite accepting path missing the first threshold \(x\) can be fooled by lowering \(u\) a sufficiently small amount, staying above 0.2. This gives a feasible negative with identical answers. The other threshold is forced symmetrically. A binary tree has countably many finite paths. For a finite menu containing the required thresholds, accept on any successful positive pair, rejecting otherwise.

## Limits

Exact inclusive comparisons and a fixed report matter. Arbitrary countable constants need not be computably enumerable. Approximation oracles for the coordinates cannot generally resolve equality. The extra intensity ports in the paper may both read zero on the adversarial reports.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, no direct estimate. A warning for searches for a cutoff certificate that may need to hit equality exactly. A proved uniform strict margin would remove this particular obstruction.
