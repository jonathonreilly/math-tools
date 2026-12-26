---
name: Interaction of two deleted regions by interpolation
does: Control a four-partition-function ratio by summable correlations of individual spins along a two-parameter deletion.
use_when: Removing two separated sets changes many edges but the separate surface costs should cancel.
kind: decay-and-gaps
field: Ising model
status: proved
checked: Four-term cancellation, FKG signs and endpoint multiplicity (Codex, by hand)
source: https://hexagonmath.org/2612.08100v1 §3 Lemma 3.1 (3.2)–(3.5) pp. 6–7
found: 2026-12-26
---

## Statement

PROVED. In a finite spatial subgraph of $\mathbb Z^d$ with Ising spins, uniform field $h\ge h_->0$, edge strength $0<\beta\le\beta_+$, write $Z$ for the partition function with uniform probability reference, $q(S)=(Z_{G\setminus S}/Z_G)^2$, $a=\log\cosh h_-$. If $P,T$ have lattice distance greater than one,
$$\left|\log\frac{q(P\cup T)}{q(P)q(T)}\right|\le 8d^2\beta_+^2(1+e^a)^2\sum_{x\in P,y\in T} e^{-a|x-y|_1}.$$

## Why it works

Scale edges incident to $P,T$ by $s,t\in[0,1]$. Their sets are disjoint. Isolated spin factors cancel in the mixed difference of log partitions. The mixed derivative is $\beta^2$ times the sum of cross covariances of edge products. CITED inputs are FKG and a spin covariance bound $e^{-a|i-j|_1}$ uniform for nonnegative couplings (paper [14], Lemma 3.2).

CHECKED. For an edge, the sum of its spins plus or minus their product is increasing. Add the two equal-sign covariance inequalities and then the two opposite-sign ones. This bounds the absolute covariance of products by the sum of the four endpoint covariances. Each anchor site has at most $2d$ edges with endpoint weights at most $1+e^a$. Integration and the square in $q$ give $2(2d)^2$.

## Limits

The exponent collapses at zero field. FKG and the cited uniform spin bound are indispensable for this version. I did not verify the full uniform renewal factorization or analytic continuation.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Open. Switch two distant cuts between replicas. The one-cut partition doubles the length while the two-cut partition returns to the original. Integrate the mixed derivative before estimating. First test the covariance of the *sum* of cut changes with the other cut, including its area and coupling factors. An absolute entrywise bound losing a power of the inverse mesh fails. The spin comparison is unavailable for Wilson links. See the batch's seam calculation.
