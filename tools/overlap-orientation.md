---
name: Forcing many restrictions by orienting overlaps
does: Forces large VC dimension of every total completion by counting which part of an overlap each labeling reveals.
use_when: Many partial labels are supported on set differences and the shared halves have comparable extension counts.
kind: counting
field: Extremal combinatorics
status: proved
checked: Codex checked the orientation, binomial ratio and entropy threshold
source: https://arxiv.org/pdf/2612.36889v1 §5, proof of Theorem 1, pp. 19–21
found: 2026-12-28
---

## Statement

PROVED in a clique incidence graph. CHECKED abstraction. Fix an integer \(r\ge1\) and \(B>0\). Consider a nonempty finite bipartite edge set between families of \(2r\)-element sets. Adjacent \(Q,R\) intersect in \(r\) elements. At each endpoint every specific half occurs as the intersection on at most \(B/\binom{2r}r\) of its incident edges. For each edge a class of total sign functions must supply some \(g\) equal to \(+\) on \(Q\setminus R\) and \(-\) on \(R\setminus Q\). Some endpoint realizes at least \(2^{r/2}/(2B)\) distinct restrictions. If \(r>8,\ B\le2\), the class has VC dimension \(>r/32\) (largest size of a set realizing every labeling).

## Why it works

The negative labels on the left and positive labels on the right partition the overlap. Orient toward the endpoint revealing at least half of it. A fixed incoming restriction forces \(t\ge r/2\) particular elements into the intersection. The fraction of halves containing them is \(\prod_{j<t}(r-j)/(2r-j)\le2^{-t}\). Some vertex gets at least half its degree incoming. Divide by the bound per restriction. The Sauer–Shelah estimate (CITED) for dimension at most \(r/32\) gives at most \((64e)^{r/32}<2^{r/4}\) restrictions, too few.

## Limits

Nonempty incidences and a degree-relative estimate matter. In the paper new vertices are added under prescribed adjacency patterns, and the ratio of counts is at most \(((1+\nu)/(1-\nu))^r\) with \(\nu=1/(150r)\). I did not check the probability of this uniform pattern event.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No use seen. There is no comparable requirement that each pair of configurations admit one common binary completion.
