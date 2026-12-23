---
name: "First-exit switching for monomer correlations"
does: "Bound a two-monomer partition ratio by a sum of products across a cut."
use_when: "A positive doubled ensemble has exactly one alternating continuation through each interior vertex."
kind: "local-to-global"
field: "Statistical mechanics"
status: "proved"
checked: "Scan author checked the defects, weights, and inverse on the image of the path switch."
source: "Heeney, Lis, Ryan and Ueltschi, https://arxiv.org/pdf/2612.37706#page=5, Theorem 2.1(b), proof on pp. 13–14."
found: 2026-12-23
---

## Statement

Let $\Lambda$ be a finite connected graph with nonnegative edge weights and $S$ an induced subgraph. Write $Z_D$ for the perfect matching weight of $D$, with $Z_\Lambda Z_S>0$. Set $M_D(a,b)=Z_{D\setminus\{a,b\}}/Z_D$ for $a\ne b$ and $M_D(a,a)=0$. For $o\in S$ and $x\notin S$,
$$M_\Lambda(o,x)\le\sum_{y\in S,\,y'\notin S,\,y\sim y'}w_{yy'} M_S(o,y) M_\Lambda(y',x).$$

## Why it works

Overlay a perfect matching of $S$ on a matching of $\Lambda$ missing $o,x$. Follow the unique alternating path from $o$ to its first exit. Remove the exit edge and switch the rest of the path. The tagged exit and the path in the image determine the original pair. Nonnegative weights let one drop the image restriction.

## Limits

Multiple admissible continuations need extra labels or a multiplicity bound. Signed weights break the last inequality. Contraction still needs a small sum of local factors.

## Tried on

- Yang–Mills mass gap (2026-12-23). Untested beyond the representation check. Four fundamental legs in SU(2) have two singlet channels. A unique unlabelled exit has no justification there. Check signs and recoverability before summing.
