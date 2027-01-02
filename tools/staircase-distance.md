---
name: Disjoint additions at the smallest staircase size
does: Identify the graph of degree-maximizing partitions at fixed staircase offset by a metric on pairs of small partitions.
use_when: Two additions are disjoint within each object but distances require disjointness across different objects.
kind: counting
field: Partition combinatorics
status: proved
checked: CHECKED by hand, cross-intersection bound, residual inequality and nonmaximal failure
source: https://arxiv.org/pdf/2612.35794v1 Theorem 1.1 and Lemmas 3.1, 4.1–2, pp. 2–5
found: 2026-12-26
---

## Statement

PROVED ([Theorem 1.1](https://arxiv.org/pdf/2612.35794v1#page=2)). Among partitions of \(T_s+q,\ T_s=s(s+1)/2,\ s\ge1,\ 0\le q\le s\), join Ferrers diagrams differing by moving one cell. Write \(d(P)\) for the number of distinct positive part sizes. The maximum-degree diagrams are exactly
\[
 \lambda_s(U,V)=(\delta_s\sqcup V)+U',\qquad
 |U|+|V|=q,\quad d(U)+d(V)=t=\max\{a+b:T_a+T_b\le q\}.
\]
Here \(\delta_s=(s,\ldots,1)\), union sorts rows with multiplicity, prime transposes, and addition pads by zeros. Labels are unique, transposition swaps them, and symmetric-difference distance between diagrams is the sum of the two label distances. For fixed \((a,b)=(d(U),d(V))\) there are as many as ordered quadruples of partitions of total size \(q-T_a-T_b\), allowing empties.

## Why it works

CITED staircase parametrization and maximum-degree characterization give the labels. CHECKED residual \(q-T_a-T_b\le\min(a,b)\), else another distinct size could be afforded. Hence apply the same staircase decomposition separately to both entries. For \(q>0\) delete a part \(m\). Then \(q-m\ge w(t-1)\) for the minimal balanced cost \(w(j)=\min_{a+b=j}(T_a+T_b)\). Since \(w(t+1)-w(t-1)=t+1\), \(m\le t\) and \(q-m\ge t-1\), giving \(2m\le q+1\). Every added cell has \(i+j\ge s+2\). An upper addition and another label's transposed lower addition could intersect only if \(i+j\) were at most the sum of their largest parts, at most \(q+1\). Row differences now add.

## Limits

CHECKED for \(s=q=2\), placing the part 2 on opposite sides gives nonmaximal diagrams \((3,2),(2,2,1)\) at distance two although labels differ by four. I did not independently establish the cited maximum-degree theorem.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no use seen. A maximal distinct-size constraint on Wilson labels is absent.
