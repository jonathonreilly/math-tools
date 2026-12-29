---
name: Rounded prefix records for Boolean intervals
does: Partition the upper ranks of a Boolean lattice with a common lower bound on top sizes.
use_when: Bottom ranks can be processed greedily but collisions across ranks are the obstruction.
kind: construction
field: Extremal set theory
status: proved
checked: CHECKED by Codex on all admissible cases through n = 10 in work/intervals.py
source: https://hexagonmath.org/2612.09561v1 pp. 7–10, Definition 3.6, Lemma 4.2 and Propositions 4.6–4.7
found: 2026-12-28
---

## Statement

**PROVED.** Let \(1\le d\le q\le n\) and \(a(q-a)\le n-q\) for all integers \(d\le a<q\). Partition the subsets of \(\{0,\ldots,n-1\}\) of size at least \(d\) into disjoint inclusion intervals whose tops have size at least \(q\) as follows.

For bottom \(A\) of size \(a<q\) put \(c=n-q,\ p(x)=|A\cap[0,x)|,\ F_a(j)=j+\lfloor cj/a\rfloor\), and \(s(x)=x-F_a(p(x))\) for \(0\le x\le n\). Add to \(A\) those positions \(x\) giving the last \(q-a\) strict record rises from \(s(x)\) to \(s(x+1)\). This is \(U(A)\). For \(a\ge q\) use \(U(A)=A\). In increasing order of size select each still-uncovered \(A\) and take \([A,U(A)]\).

## Why it works

**PROVED.** Since \(s(n)=q-a\), upwards steps are unit steps off \(A\), and the required records exist. Mutual containment in each other's tops forces comparability. For \(a\le b\) take the first \(x\in A-B\), breaking equal-size ties so it comes before \(B-A\). If \(z\) is the next \(B-A\) after \(x\), the \(A\)-count advances by at least one more. Lemma 3.5 gives \(\Delta F_a>\Delta F_b+q-b\) between these positions, contradicting \(\Delta F_a\le z-x\le\Delta F_b+q-b\) from the two records. If all \(B-A\) precede \(x\), the excess at \(x\) is at least \(b-a+1\) for \(B\). The reverse comparison from the first difference uses \(b(q-b)\le c\). Comparable overlaps are already removed by the greedy rule.

## Limits

**CHECKED.** Direct record enumeration through \(n=10\) found 1,045 candidate intervals, 567 overlapping pairs all comparable, and 87 complete partitions including singleton cases. No replay of larger formal certificates. The numerical condition is sufficient only.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct use. Ordering plaquette subsets cannot by itself bound signed weights of covered intervals.
- **ARGUED** Stanley depth of squarefree Veronese ideals (2026-12-28) — worked in the stated range. Try \(q=d+\lfloor(n-d)/(d+1)\rfloor\). A violating middle rank ends this guarantee.
