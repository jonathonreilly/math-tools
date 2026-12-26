---
name: Independent stopping rounds for interval partitions
does: Stop repeated cut refinements with bounded complexity and small peak discarded load.
use_when: Recording all jobs that cross a new time cut would force yet more cuts.
kind: construction
field: Approximation algorithms
status: proved
checked: CHECKED by Codex on the variation budget, independence at a slot and the representative count.
source: https://hexagonmath.org/pdf/2612.08190v1 pp. 5, 9–10, §2.4 Lemma 7
found: 2026-12-26
---

## Statement

PROVED. Jobs occupy consecutive slots of a finite time interval and fixed disjoint space intervals while simultaneous, inside a unit band subdivided into \(L\) equal subbands. Each job lies wholly in one subband. Initial jobs have sum of heights at most \(M\ge1\). Call all others future jobs. For \(0<\tau<1,\ 0<\zeta\le1\), put \(k=\lceil2/\tau\rceil,\ M_1=(1+2M/\zeta)(2+4/\zeta)^k\). Take \(L\) with \((1+4M_1/\tau)e^{-2\tau^2 L}<1\).

One can discard future jobs of simultaneous load at most \(2\tau\) at every slot and in each subband retain a distinguished family containing its initial jobs of total height at most \(M_1\), with at most \(M_1\) consecutive time pieces. Every other undiscarded job fits one piece. At any slot, sum over subbands the distinguished start and end heights at boundaries internal to the respective current pieces. The total is at most \(k\zeta\).

## Why it works

Greedily cut before accumulated endpoint variation exceeds \(\zeta\). Globally run \(k\) rounds, each time adding all unrecorded jobs crossing old cuts and refining within the pieces. Each cut costs at most unit added height. For height \(H_i\) and piece count \(p_i\), \(H_i\le H_{i-1}+p_{i-1}-1,\ p_i\le p_{i-1}+2H_i/\zeta\). Thus both are bounded by \(M_1\).

Choose a uniform round independently per subband. Use the preceding partition and records there, deleting that round's additions there. Each round contributes at most \(\zeta\) variation across its selected subbands. CHECKED. A future job occurs in only one addition list, giving expected deleted load \(\le1/k\) at each slot. Subband loads are independent there and bounded by \(1/L\). Partition the union of all additions at tolerance \(\tau/2\) **before** the draws. At most \(1+4M_1/\tau\) representative slots suffice for every possible deletion. Hoeffding at \(3\tau/2\) and interpolation by variation finish.

## Limits

Requires an existing packing for the structural statement. A job crossing spatial subbands can break independence. The paper separately removes temporary placements, credits capacity down its time tree and searches for one choice per original job. I did not audit the search complexity.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No current use. Dropping a small fraction of interactions still gives an extensive pressure error unless one can couple the two volumes before deletion.
