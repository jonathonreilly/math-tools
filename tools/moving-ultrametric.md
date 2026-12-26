---
name: Encoding moving representatives in one fixed ultrametric
does: Track a changing finite metric by codes with bounded distortion and bounded aggregate recoding cost.
use_when: Recomputing a hierarchy at every time causes large jumps when pair distances barely cross thresholds.
kind: multiscale
field: Metric geometry
status: proved
checked: CHECKED the dyadic reset charges, bottleneck inequalities and code variation by hand. No check of the full online algorithm.
source: https://arxiv.org/pdf/2612.40044 §7.3, (7.10)–(7.15), pp. 34–35
found: 2026-12-26
---

## Statement

PROVED. Let $M\ge2$ labeled points $a_j(t)$ move in a finite metric space from one common starting point, and $V=\sum_{t,j}d(a_j(t-1),a_j(t))$. One fixed finite ultrametric admits causal codes $E_t(j)$ with
$$d(a_j(t),a_l(t))/(M-1)\le\rho(E_t(j),E_t(l))\le8d(a_j(t),a_l(t)),$$
$$\sum_t\max_j\rho(E_{t-1}(j),E_t(j))\le16(M-1)V.$$

## Why it works

CHECKED. Start each pair label $q$ at zero. For current distance $x$ keep $q$ if $q/8\le x\le q$. Otherwise reset to zero for zero distance and to $2\cdot2^{\lceil\log_2 x\rceil}$ otherwise. A positive reset has $q/4<x\le q/2$. Moving to the next reset costs at least $1/8$ of the label change in distance variation. Thus the largest changed old or new label $R_t$ (zero for no change) sums to at most $16(M-1)V$, using $\max(q,q')\le2|q-q'|$ for distinct dyadic labels and the triangle inequality.

Give indices their single-linkage distance, the minimum over paths of the largest pair label. Simple paths have at most $M-1$ steps and the direct edge is available. This proves both distortion bounds. In the resulting ball tree use **one coordinate for every nonempty proper subset** $S$ of indices. For $j\in S$ with $S$ a ball use its parent's diameter, otherwise zero. Use the maximum over coordinates of the larger of two differing symbols (zero for equality), with alphabet zero and all attainable dyadic labels. The two children at a least common ancestor give the distance. At any threshold above $R_t$ the below-threshold connected components agree across the update, so every larger symbol stays fixed.

## Limits

There are $2^M-2$ coordinates. Coincident points must share a zero class. Without hysteresis oscillation across a dyadic boundary can cause unbounded recoding relative to motion.

## Tried on

- Yang–Mills (2026-12-26). No present use seen. The distortion already depends on the pool size. No cutoff-independent pool for the boundary was obtained.
