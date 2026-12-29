---
name: Detecting spectral multiplicity with moving local sources
does: Exclude extra low-energy directions even when their overlaps with every fixed probe vanish.
use_when: A limiting two-point function has one pole but the approximants could have nearly invisible additional states.
kind: decay-and-gaps
field: Constructive field theory
status: proved
checked: CHECKED the singular-value argument, rank obstruction and its failure without visibility by hand. The cited mixing and ultraproduct localization results were not checked.
source: https://github.com/tnflas/papers/blob/adfea5b6b7dfec4190cb72e5c10a71c411cf09be/Mathematics/Ising/35-High-Temperature-Ising-Mass-Curvature.pdf Lemma 2.2, (2.6), (2.11), §§2.2–2.5 pp. 4–10
found: 2026-12-28
---

## Statement

PROVED (rank argument abstracted from §2). At almost every momentum $p$ let $P_n(p)$ project onto a target band of a self-adjoint $H_n(p)$. Let $A_n(p)$ take vectors of a finite-dimensional local source space into this fibre. Suppose $P_n A_n A_n^* P_n\ge cP_n$ for the same $c>0$ at all stages. Let $q\ge0$ be a continuous cutoff at least one on the band. Assume for every sequence $n\to\infty$, allowed $p_n$ and $d$ orthonormal sources, the $d$-by-$d$ matrices with entries
$\langle A_n f_i,q(H_n)A_n f_j\rangle$
have a subsequence converging to a matrix of rank $<d$ (zero is allowed at escaping momenta). Then eventually $\operatorname{rank}P_n(p)<d$ almost everywhere.

## Why it works

CHECKED. If the rank persists, take a rank-$d$ subprojection $P'$ of $P_n$. Put $L=P'A_n$. The isometry $L^*(LL^*)^{-1/2}$ maps an orthonormal basis of its source $\operatorname{ran}P'$ to local sources. Their projected Gram matrix is at least $cI$, and so is the cutoff Gram matrix. That survives any convergent subsequence.

PROVED source mechanism. In the Ising application the integral of squared local conditional projections over translations bounds the norm from below on a band. Plancherel gives the fibre estimate. Moving grids discard thin boundary strips, and a product approximation below twice a known gap removes all components with two or more excited cells. Iterating the single-cell terms keeps the sum of squared sizes controlled. Positive time smoothing and CITED localization give compactness for sources allowed to vary with the cutoff.

## Limits

CHECKED. A two-dimensional band with only the first coordinate probed has the same observation as a one-dimensional band. The lower frame inequality fails. ARGUED. The Ising construction of that inequality uses a prior lower gap and pinned mixing.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · Worth trying with charge-resolving probes. Test a center-odd electric sector against local contractible loops. Every vacuum-to-odd matrix element vanishes, so the local-only proposal fails if such a level lies in the band. See the separate periodic trace criterion for a weaker diagonal condition.
