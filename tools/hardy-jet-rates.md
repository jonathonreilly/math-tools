---
name: Reading common zero multiplicities from finite convolution spectra
does: Resolves repeated roots and equal-radius roots by polynomial corrections to exponential decay.
use_when: Finite sections are ill-conditioned and a boundary defect could be mistaken for a common interior zero.
kind: decay-and-gaps
field: Hardy spaces and operator theory
status: proved
checked: CHECKED here, corner minor, radial scaling and zero shift, no relative-error asymptotics checked
source: https://arxiv.org/pdf/2612.41445v1 §2.7, Theorem 2.7.2 and Lemma 2.7.4, pp. 33–36
found: 2026-12-26
---

## Statement

PROVED. For \(f,g\in H^2(\mathbb D)\), not both zero, let \(T_N(f)_{ij}=f_{i-j}\) for \(0\le i,j<N\) (Taylor coefficients, zero at negative indices). Order the eigenvalues of \([T_N(f),T_N(g)][T_N(f),T_N(g)]^*\) increasingly from index 1. Write \(m(a)=\min(\mathrm{ord}_a f,\mathrm{ord}_a g)\) with infinite order for the zero function, \(s=m(0)\). Exactly \(\min(s,N)\) eigenvalues vanish. For each nonzero common root include \((|a|,2l-m(a)-1)\), \(1\le l\le m(a)\), and sort lexicographically. For every fixed entry \((\rho_j,q_j)\),
\[
 \lambda_{s+j,N}\asymp_{f,g,j}\rho_j^{2N}N^{2q_j}.
\]
At any fixed index past a finite list the \(2N\)-th root tends to 1.

## Why it works

Remove \(z^s\) by dropping zero rows and unused columns. Enclose the desired roots inside a radius \(R<1\) missing all common zeros on the circle. For their finite Blaschke product \(B\), the orthogonal complement of \(BH^2\) has a basis of evaluation and derivative kernels. Truncations of these vectors annihilate the row up to their discarded tails, controlled by \(N\) backward shifts on this fixed space. These shifts have Jordan blocks at conjugate roots.

CHECKED. After dividing a block power by \(a^N\), entries on diagonal offset \(h\) are \(\binom Nh a^{-h}\). The largest degree of a size-\(k\) minor is \(k(m-k)\), attained at the upper right corner since scaling its leading columns by factorials gives a falling-factorial Vandermonde. Ratios of successive exterior norms give exactly the listed powers in reverse order. For the lower bound diagonal conjugation by \(\mathrm{diag}(R^i)\) costs \(R^{N-1}\) on singular values. The dilated symbols after division by the rescaled Blaschke product have a bounded Bézout inverse by finite interpolation. The remaining finite Blaschke compression has the small singular values of that same shift model at \(a/R\). Thus \(R^{N-1}(\rho/R)^N=\rho^N/R\). Let \(R\) approach one past a finite list.

## Limits

Constants depend on root separation and the jet basis. A double root gives powers \(-2,2\) on eigenvalues, two simple roots of equal modulus give \(0,0\). Subexponential loss need not mean a bounded inverse.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. A Wilson moment Hankel matrix lacks the two-symbol triangular convolution factorization. Matching a few small eigenvalues cannot establish a uniform gap.
