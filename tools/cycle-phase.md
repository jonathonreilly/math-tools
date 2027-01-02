---
name: Phase shifts for synchronous cycles
does: Construct a long simple cycle in a directed product even when one period divides the other.
use_when: Simultaneous steps repeat too soon and one factor has a short return loop.
kind: construction
field: Extremal graph theory
status: proved
checked: I checked residue separation, capacity and the equal-period endpoint by hand.
source: https://arxiv.org/pdf/2612.35806v1 pp. 11–12, Lemma 7.1 and Remark 7.2
found: 2026-12-26
---

## Statement

**PROVED.** Take the directed product (both coordinates must follow an arc). The first graph has a simple directed cycle of length \(k=h\kappa\), \(\kappa\ge1\). The second has a simple \(h\)-cycle \(Q\), \(h\ge5\) prime, and a directed triangle \(D\) sharing just its base point with \(Q\). Then there is a simple cycle of length
\[
 k j,\qquad j=h-\lceil(h-3)/\kappa\rceil.
\]
In particular \(j=h-1\) once \(\kappa\ge h-3\). An injective arc-preserving map carries the conclusion to any larger graph. In the paper the map stacks dice on disjoint ordered alphabets with fixed face counts. Cross-block wins exactly cancel the cross terms of half the squared face count, so a neutral block leaves the desired advantage unchanged.

## Why it works

**CHECKED.** Let \(M=j\kappa-3\). We have \(0\le M\le h(\kappa-1)\), so distribute \(M\) long laps among \(h\) blocks with at most \(\kappa-1\) per block. End each block with one triangle. The total time is \(hM+3h=kj\). Run the first cycle steadily. Lap starts in block \(i\) have residue \(3i\bmod h\), different across blocks. Inside one block their differences are positive multiples of \(h\) below \(k\). A repeated pair would give the same time modulo \(k\) and the same offset from a lap start, since every second-coordinate vertex determines that offset. Thus the starts, then the times, coincide.

## Limits

**CHECKED.** For \(k=h\) the construction is just \(h\) triangle laps, giving \(3h\). The proof only needs \(\gcd(3,h)=1\) for the phase step. Additional common vertices can destroy offset recovery. The construction does not certify maximality or the paper's large computer seeds.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. Distinct product paths supply a lower count, with no upper control of signed weights or the pressure defect.
- **ARGUED · Long cycles in constrained product graphs (2026-12-26).** Test for a single extra return loop before attempting a Hamilton cycle. The bound leaves vertices unused. Untested outside this source.
