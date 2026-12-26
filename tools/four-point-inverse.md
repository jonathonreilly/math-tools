---
name: Four-point identification of a centered inverse
does: Turns off-diagonal double differences, low-energy compactness and a high-index bound into a uniform first gap and Hilbert–Schmidt convergence.
use_when: Potentials are only observable modulo one-variable terms and the first inverse eigenvalue could escape.
kind: decay-and-gaps
field: Spectral convergence on random graphs
status: proved
checked: CHECKED here by norm expansion, a finite-rank contradiction and a concentrating-mode counterexample.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Spectral-convergence-for-critical-FK-Ising-planar-maps-October-5-2026/spectral-convergence-critical-fk-ising-planar-maps.pdf — §9, centered inverse kernels, compactness criterion and its application, with §7 dyadic estimate
found: 2026-12-22
---

## Statement

**PROVED** (§9). In real $H=L^2[0,1]$, take finite-dimensional $H_n$ containing constants, and self-adjoint $B_n\ge0$ there with kernel exactly the constants. Extend its mean-zero inverse $K_n$ by zero on constants and $H_n^\perp$, with kernel $k_n$. Assume

1. Every sequence $n_j\to\infty$, $v_j\in H_{n_j}$ with $\|v_j\|^2+\langle v_j,B_{n_j}v_j\rangle$ bounded has a strongly convergent subsequence.
2. The positive eigenvalues in increasing order, with multiplicities and padded by infinity, obey $\nu_{n,i}\ge c i^p$ for all sufficiently large $n$ and $i$ with **fixed** thresholds, $c>0,\ p>1/2$.
3. For a kernel $k\in L^2$ with each marginal zero,
$D k_n\to D k$ almost everywhere, where
$Dk(x,x',y,y')=k(x,y)-k(x,y')-k(x',y)+k(x',y')$.

Then $\sup_n\|K_n\|_{\rm op}<\infty$ and $k_n\to k$ in $L^2$. In particular the first positive eigenvalues are bounded away from zero. No quantitative lower bound follows from qualitative compactness alone.

## Why it works

**CHECKED.** For centered kernels, integrating out $x',y'$ returns $k$ and the four terms are pairwise orthogonal, so $\|Dk\|_2=2\|k\|_2$. If $M_n=\|K_n\|_{\rm op}\to\infty$ along a subsequence, after division by $M_n$ all but the finitely many indices below the threshold have squared sum at most $c^{-2}M_n^{-2}\sum_{i\ge i_0}i^{-2p}\to0$. Each surviving positive limiting coefficient has a unit eigenvector of energy tending to zero, hence compact. Extract to obtain a centered limit of norm one with zero double difference, impossible. With $M_n$ bounded, truncate past $N$ instead. The squared remainder is at most $c^{-2}N^{1-2p}/(2p-1)$. Compactness now applies to every mode with positive limiting coefficient. Every limit has the prescribed difference and hence equals $k$.

**PROVED** (§§7,9) the application uses linear block approximants of rank $O(2^j)$ with squared error $\le C2^{-7j/10}\langle v,B_nv\rangle$. Intersect the kernel of the approximant with the first rank-plus-one eigenvectors for the high-index bound. Compactness also needs precompact images at fixed level, supplied by matching two tour orders. **CHECKED** the dyadic mass, squared oscillation and overlap exponents sum to $-1+1/5+1/40=-31/40<-7/10$. The random circuit estimates and identification of conductivity were not rederived.

## Limits

**CHECKED.** Drop (1). Let $e_n$ equal $\sqrt n$ on the first half of $[0,1/n]$, $-\sqrt n$ on its second half and zero elsewhere. On $\mathrm{span}(1,e_n)$ assign $B_ne_n=e_n/n$. Then (2) holds past index one and $Dk_n\to0$ a.e., but $\|K_n\|=n$. The cutoff $p>1/2$ pays for an inverse-square sum, not a universal threshold for having a gap.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** On a fixed spatial torus, try common gauge-invariant coarse observables for a physical-time transfer operator. Test whether energy-bounded unit vectors orthogonal to any fixed coarse space can persist as its resolution increases. A concentrating mode like the one above kills compactness. For trace control one should smooth in time first and bound the tail with multiplicities. A fixed-volume lower bound alone cannot distinguish a photon with energy of order inverse box size. See the rectangle test linked from coverage.md.
- **ARGUED · Spectral universality of critical random geometry (2026-12-22), untested.** Look for four-terminal voltage limits where two-terminal self-energies diverge. Check the high-index exponent before trying to identify individual eigenfunctions.
