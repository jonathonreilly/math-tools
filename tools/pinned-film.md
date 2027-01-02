---
name: The cost of fixing cell interiors in a size comparison
does: Compute the loss of a winding comparison with a free collar by reducing extremal cores to equal and opposite boundary films.
use_when: A pointwise gluing estimate is supposed to survive summation over thin cell margins.
kind: counterexample
field: Critical Ising model and random clusters
status: proved
checked: CHECKED the product extrema, two-film weights, area coefficients and both thickness thresholds by hand. The critical inputs and lattice coverings were not independently proved.
source: https://hexagonmath.org/2612.09449v1 Hübner, Theorem 2, Lemma 5 and Theorem 10, pp. 2–5 and 7–8
found: 2026-12-29
---

## Statement

PROVED in the paper using CITED critical estimates. Take the nearest-neighbor simple cubic critical Ising random-cluster law with $q=2$ and $p=1-e^{-2K_c}$ on periodic cubes of sides $jL$, $j=1,2$. Tile by $L$-cells. Fix every bond with both ends in the central $M=L-2w$ cube of each cell, with integers $L\ge4$, $1\le w\le L/4$. Leave other bonds free and put $d=2w+1$. Let $q_j$ be the conditional probability of no open cycle with odd winding in direction one.

Use four labelled large cubes with numerator factors $q_2,q_2,1-q_2,1-q_2$ and six small cubes with denominator factors $q_1$ three times and $1-q_1$ three times. Each factor has its own core assignment, fixed identically in the event sum and its normalization. Let $a_*$ be the minimum product ratio, $a_o$ the ratio when every core bond is open. Let $F(W,d)$ be the log ratio of equal to opposite fixed terminal spin partition functions for a square film of transverse width $W$, length $d$ bonds, free lateral sides. Then $f_d=\lim_{W\to\infty} F(W,d)/W^2\asymp d^{-2}$ and
$$
 -\log a_*=8 f_d L^2+O(L/d),\qquad
 -\log a_o=5 f_d L^2+O(L/d).
$$
Along growing sizes $a_*$ stays bounded away from zero exactly for $w=\Omega(L)$, and $-\log a_*=o(L)$ exactly for $w/\sqrt L\to\infty$.

## Why it works

PROVED. Compare tiled and untiled films by revealing end-face pins in bands at distances of order $r=d,2d,\ldots$ from the lateral cuts, starting with the boundary strip of width $d$. At each scale use $O(W/r)$ pieces with common neighborhoods and identical earlier pins. This costs $O(W/d)$ in logs per tile. Compare two tilings of a common multiple to obtain $F(W,d)=W^2 f_d+O(W/d)$ for $W\ge d$, also for periodic lateral sides.

CHECKED. By monotonicity the minimum is $(q_2^o)^2(1-q_2^c)^2/[(q_1^c)^3(1-q_1^o)^3]$, with $o,c$ denoting open and closed cores. A free winding tube bounds the negative log of $1-q_2^c$ by $O(L/w)$. For open cores, forcing the complement of a seam film open gives a lower bound on $q_j^o$. For an upper bound keep only direct films between cores. With equal and opposite terminal weights $A,D$ put $F=\log(A/D)=F(M,d)$. One small row costs $e^{-F}$ in the twist ratio. In a large row the ratio is $4AD/[2(A^2+D^2)]$. Four rows cost at most $16e^{-4F}$. When $M<d$ the required error is bounded and the first comparison suffices. Thus $-\log q_j^o=j^2 L^2f_d+O(L/d)$. Two large absence events cost eight area units. Opening the three small denominator cores subtracts three units. The quadratic cost dominates the linear error when $L/d$ grows.

## Limits

The obstruction is for this pointwise ratio. Even grouping identical multisets of core patterns retains the all-open example. Summation with compensation between different interiors is unrestricted. Critical Ising estimates, the twist representation and edge monotonicity are essential for the stated powers.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, diagnostic only. Before seeking a Wilson comparison for every interior with a shrinking collar, test coherent interiors against a relative twist and estimate the conditional film free energy. A divergent loss in the proposed ratio kills that pointwise route. No Ising power law or ordering is asserted for SU(2).
