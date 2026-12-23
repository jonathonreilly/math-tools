---
name: Absorbing saturated permutation cycles
does: Reduce Burnside averaging for cubic graphs to independent chains of length doublings.
use_when: An edge orbit consumes the full local degree at one endpoint.
kind: counting
field: Graph enumeration
status: proved
checked: CHECKED the attachment weight and surviving ratios by orbit and factorial counting
source: https://hexagonmath.org/2612.05826v1 §§2–3, Lemma 3 pp. 3–8
found: 2026-12-22
---

## Statement

PROVED, unmarked specialization. Count unlabeled finite simple graphs with every degree in a fixed subset of $\{0,1,2,3\}$, by ordinary size variable $z$. Sum over multiplicities $s_j$ of distinguishable surviving permutation cycles with weight $\prod_j(z^j/j)^{s_j}/s_j!$. Within a $j$-cycle take any of $\lfloor(j-1)/2\rfloor$ distance orbits (cost two each) and, for even $j$, the antipodal orbit (cost one). Between survivors of lengths $i,j$ take any subset of $g=\gcd(i,j)$ orbits, costs $(j/g,i/g)$ per orbit, only if both costs are at most two.

If degree three is allowed and $3\mid j$, at each survivor independently attach $k_a\ge0$ removed cycles of length $aj/3$ for $a=1,2$, at cost $ak_a$ and factor $(z^{aj/3}/a)^{k_a}/k_a!$. Retain only allowed final degrees on survivors. The resulting sum is the counting series.

## Why it works

A joining orbit with cost three exhausts the shorter cycle. Its neighbour is already occupied and cannot itself be removed. Its $g=j/3$ orbit choices divide by the rotation factor $ag$, leaving $1/a$. Choosing survivor labels and distributing the rest among individual neighbours cancels the old multiplicity factorial exactly. Remaining reduced length ratios are $1,2,1/2$. Thus sweep one odd base at a time, retaining counts of cycles at each used degree on adjacent levels.

## Limits

No simplicity correction may be dropped. Choose subsets of distinct orbits. At maximum degree four ratios involving three can remain. I checked the factorization, not the bit bounds or faster formal Gaussian algorithm.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No direct use. Local gauge intertwiners are not capped at three incidences. Natural target is Pak’s conjecture on counting unlabeled regular graphs at the next degree.
