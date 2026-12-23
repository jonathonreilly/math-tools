---
name: Positive correction by counting coarsenings
does: Turn alternating partition weights into a positive majorant and pay its mass only on exceptional samples.
use_when: The signed error is small on average but an absolute estimate loses one order.
kind: counting
field: Analytic number theory
status: proved
checked: CHECKED by Codex — recounted the disjoint pairs across a failed split and the one-sided error conversion.
source: https://hexagonmath.org/2612.05709v1 — Counting central subsets, The signs of the corrections and The cubic estimate
found: 2026-12-22
---

## Statement

PROVED (combinatorial part of the upper correction). On a labelled set of at most six elements let $N_j$ count selected unordered partitions into $j$ blocks. Under the following conditions $6N_4-24N_5+120N_6\ge0$.

* For five elements, selection at rank five forces at least four rank-four partitions.
* For six, a rank-five partition is selected exactly when its doubleton is good. A pair is good if every balanced split into triples keeping that pair together passes a given test. A good pair and **any** disjoint pair force the partition with these two doubletons and two singletons at rank four. If every test passes, select rank six.

The weights are $j!/j$ with alternating sign, from averaging over orders before estimating discrepancies.

## Why it works

CHECKED. If some split fails, every good pair crosses it. Of its six disjoint partners at most four cross. With $b$ good pairs, duplicate counting loses at most $4b/2$, leaving $6b-2b=4b$ partitions. If all pass there are at least $45$ and the surplus is at least $270-360+120=30$. Smaller ranks are immediate.

To use this, suppose errors $e_i$ have $|\sum e_i|\le s$. Off a bad set $B$ sum their absolute values to at most $g$. On $B$ suppose $e_i=u_i-L_i(M)+m_i(M)$ for this nonnegative correction $M$, positive linear functionals $L_i,m_i$, and $\sum_B|u_i|\le u$. Then $\sum|e_i|\le s+2(g+u+\sum_B m_i(M))$ by $|e|=2e_+-e$. A quadratic mass times a linear exceptional weight gives a cubic error.

## Limits

The paper uses squarefree products and centrality of logarithmic sums. Without forced coarsenings a single negative rank-five term defeats the claim. The analytic removal of other profiles and CITED distribution estimates were not verified.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. No direct use seen. For signed surfaces one would need a finite profile reduction and positive coarse weights first. The Elliott–Halberstam problem is the natural wider target, though the small excess above exponent one half is crucial here.
