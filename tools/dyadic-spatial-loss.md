---
name: A temperature average and a one-sided spatial comparison
does: Convert one average on a large spatial cube and one-sided doubling errors into a small four-axis defect on some smaller cube.
use_when: Individual finite-volume defects may have exceptional sizes and the spatial volume grows cubically.
kind: decay-and-gaps
field: Transfer operators and finite-size scaling
status: conditional
checked: CHECKED by Codex by hand and Lean 4.33.1 for scalar composition, finite spectral powering and numerical bounds in work/Entrance.lean and work/Spectral.lean
source: https://doi.org/10.5281/zenodo.25649205 pp. 6–8 for dyadic endpoint comparison only. New deduction here using the geometry in the library entry short-side-defect.md
found: 2026-12-26
---

## Statement

CHECKED conditional synthesis. Let Z on positive integral side lengths be symmetric, positive and finite. In each length t separately suppose \(Z=\sum_j\lambda_j^t\) for a finite or countable nonnegative spectrum depending only on the other lengths, with multiplicity. Put
\[
 H_L(t)=2\log Z(t,L,L,L)-\log Z(2t,L,L,L).
\]
Fix integers \(d\ge1,n\ge0\), \(t_i=2^i d,\ L_i=128t_i\) for \(0\le i\le n\). Assume
\[
 \frac1{n+1}\sum_{i=0}^n8^{i-n}H_{L_n}(t_i)\le\frac1{35},
 \qquad 8H_{L_k}(t_i)-H_{L_{k+1}}(t_i)\le4
 \quad(0\le i\le k<n).
\]
Then for some \(D=L_i\),
\[
 0\le16\log Z(D,D,D,D)-\log Z(2D,2D,2D,2D)\le 1/100 .
\]
Everything uses a single coupling. No prior gap, vacuum normalization or limiting pressure is assumed.

## Why it works

CHECKED. A one-axis defect is minus the logarithm of the sum of squares of the normalized weights at t. It is nonnegative and decreases on doubling time. Indeed for weights p summing to one, \(\sum p^4\ge(\sum p^2)^3\) by Jensen with probabilities p. Choose i with terminal contribution at most \(1/35\). Move down spatial sizes at this same time. The additive errors sum to at most \(\sum_{k\ge0}8^{-k}/2=4/7\), giving \(H_{L_i}(t_i)\le3/5\).

The largest normalized weight is at least \(\sum p^2\). Normalize it to one. The remaining sum at time \(t_i\) is at most \(e^{3/5}-1<5/6\), since \(\log(11/6)\ge2(x+x^3/3)>3/5\) for \(x=5/17\), by integrating \(2/(1-x^2)\). At \(s=64t_i=D/2\) the remaining sum is at most \((5/6)^{64}\). Thus \(H_D(s)\le2(5/6)^{64}<1/50000\).

Let \(A_j,B_j\) be the time defects at s and 2s on a spatial box with j sides 2D and the others D. For \(j<3\), let \(X_j\) be the defect doubling one remaining D side at time s. Doubling that side and time in either order gives \(A_{j+1}+2X_j=2A_j+B_j\) by symmetry at time 2s. Thus \(B_j\le A_j,\ A_{j+1}\le3A_j\). Splitting the full defect into successive axis doublings gives \(8B_0+4B_1+2B_2+B_3\le65A_0\). The finer short-side bounds in the existing library are unnecessary for this threshold.

CHECKED alternative way to test the second hypothesis. Write \(A(t,L)=8\log Z(t,L,L,L)-\log Z(t,2L,2L,2L)\). Its left side is exactly \(2A(t_i,L_k)-A(2t_i,L_k)\). Three spatial doublings show \(A\ge0\), so \(A(t_i,L_k)\le2\) suffices.

## Limits

The second condition is an absolute finite-size error. An unspecified bound per site is inadequate. For \(Z=1+\exp(-\rho\,\mathrm{volume})\), take any fixed \(n\ge28\) and send \(\rho\downarrow0\). The average passes while the comparison tends to \(7\log2>4\) and the conclusion fails. This is a positive power sum with simple top in every direction for each positive ρ.

Lean checks the choice of row, geometric carry, cross-axis composition and numerical bounds in [Entrance.lean](../work/2026-12-26/b24/Entrance.lean). The hypothesis named lift there is not discharged in that file. Its finite spectral step is checked separately in [Spectral.lean](../work/2026-12-26/b24/Spectral.lean). With top weight one and remaining weights \(y_j\in[0,1]\), write \(S_k=\sum_j y_j^k\). The theorem at64 takes \(6(1+S_1)^2\le11(1+S_2)\) and proves \(100000 S_{64}<1\). For a countable spectrum use the hand bound \(6S_1\le5\), apply the finite budget lemma to increasing partial sums and pass to the limit. The logarithms, limits and spectral interpretation are hand arguments. The Ising paper does not claim this criterion.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open. Fix d in lattice units by rounding a chosen physical unit up at each cutoff. Fix n before refinement. The side found is bounded by \(128\cdot2^n ad\) in physical units with mesh a. First test \(2A(t,L)-A(2t,L)\) at \(L=128t\). A two-phase plateau can violate it. A massless gas with spatial density of states proportional to energy squared instead spoils the average. No Wilson estimate of either quantity is supplied.
