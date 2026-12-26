---
name: Integral cutoff of Boolean harmonic blocks
does: Tests whether an invariant residue table lifts with all high rational harmonic blocks zero.
use_when: Subset-pair entries depend on their two weights and intersection size, and denominators obstruct modular diagonalization.
kind: algebraic
field: Algebraic combinatorics
status: proved
checked: CHECKED by Codex by shifted Pascal inversion and a descending block argument.
source: https://hexagonmath.org/2612.08202v1, §§1 and 3, Harmonic cutoff and Rank formula
found: 2026-12-26
---

## Statement

PROVED. Let $Y$ be an integer matrix on pairs of subsets of $[N]$ invariant under simultaneous permutations. Write $a=|X|, b=|Z|, u=|X\cap Z|$. For integers $m\ge0,D\in\mathbb Z$, there exists an invariant integer $A\equiv Y\bmod D$ with all rational harmonic blocks $j\ge m$ zero iff every consecutive order-$m$ forward difference of $Y(a,b,u)$ in $u$ is divisible by $D$. Use the full interval $\max(0,a+b-N)\le u\le\min(a,b)$, with no test on shorter lines. Modulo zero means equality.

Explicitly, $d=\lfloor N/2\rfloor$, $H_i=[i,N-i]\cap\mathbb Z$. Expand $A=\sum_{i=0}^d C_i(a,b)\binom ui$ with $C_i$ supported on $H_i^2$. On $H_j^2$ the rescaled block is
\[
D_j(a,b)=\sum_{i=j}^d
\frac{\binom ij^2\binom ai\binom bi}{\binom{N-2j}{i-j}}C_i(a,b).
\]
Rational rank is $\sum_j(\binom Nj-\binom N{j-1})\mathrm{rank}(D_j)$, using zero for a negative lower index.

## Why it works

CHECKED. Interpolation on a line starting at $l$ uses the integer basis $\binom{u-l}i$. Vandermonde translates to $\binom ui$ by a unit triangular integral matrix, invertible over every residue ring. Taking differences shifts coefficients down, so divisibility removes precisely the tail $i\ge m$. Truncate that tail for the lift. In reverse the top remaining block is the top coefficient times nonzero row and column scalings, giving descending vanishing. PROVED the multiplicities arise from lifting kernels of the subset down maps to every weight by incidence matrices.

## Limits

Do the arithmetic before rational block scaling. Retaining even a few low blocks can have high rank. This test does not minimize rank among arbitrary lifts. I did not check the later exact rank thresholds.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. Permutations of all plaquettes are not Wilson symmetries. Test on equal-cardinality sets with different adjacency before compressing any putative block kernel.
