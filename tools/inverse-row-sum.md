---
name: Inverse-transfer sum rule
does: Bounds the variance of separated insertions by a diagonal sum with no distance series.
use_when: One step expands support by a bounded amount even after conjugation by the inverse.
kind: bound
field: Classical spin systems
status: proved
checked: Codex checked the transpose identity and the Fourier obstruction by hand.
source: https://github.com/Jehu-Lara/yang-mills/blob/128eead22451eaf123e01aa6a4a3ad0e70166c7b/G24/paper/uniform-gap-excess.tex L110–126
found: 2026-12-25
---

## Statement

PROVED (Lara, algebraic form). Let $T$ be a real symmetric positive definite finite matrix with unit leading vector $\Omega$, $T\Omega=\Omega$, and norm on $\Omega^\perp$ at most $e^{-m}$ for $m>0$. For real matrices $b_j$ with a common transpose sign and $[Tb_iT^{-1},b_j]=0$ for $i\ne j$, write $\langle b\rangle=\Omega^\top b\Omega$. Then
\[
 \|\sum_j(b_j-\langle b_j\rangle)\Omega\|^2\le
 (2\sinh m)^{-1}\sum_j\|b_j\|\,\|T^{-1}b_jT\| .
\]
In the paper $T$ is the normalized row transfer made from a product of positive definite site factors sandwiching positive diagonal nearest-neighbour weights. Intervals one site apart with at least one unused site between them give the commutation.

## Why it works

CHECKED. The form $T^{-1}-T$ kills $\Omega$ and dominates $2\sinh m$ on the complement. Its mixed matrix element between $b_i\Omega$ and $b_j\Omega$ is the expectation of the displayed commutator times the common sign. Discard the negative diagonal term and bound the inverse term by Cauchy–Schwarz.

## Limits

CHECKED. The inverse conjugations must be bounded uniformly for size-independent estimates. Projected transfers have null directions. Even an injective compact kernel can have unbounded inverse conjugations. The gap is an input.

## Tried on

- Yang–Mills (2026-12-25) — CHECKED, failed as a general compact-group estimate. A Fourier shift through circle convolution with the Wilson weight costs $I_j(\beta)/I_{j+1}(\beta)$, unbounded for fixed positive coupling. Test the first raising component before continuing.
