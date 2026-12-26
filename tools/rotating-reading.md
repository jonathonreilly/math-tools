---
name: Breaking reflected ties by radial displacement
does: Recover the maximal two-focus radius of a discrete complex measure from one polynomial evaluation per degree.
use_when: The absolute value on a whole circle fails to distinguish a pair of reflected exponential profiles.
kind: rigidity
field: Complex analysis and moments
status: proved
checked: CHECKED by Codex for the reflection identity, tail separation and bounded-gap argument
source: https://hexagonmath.org/2612.08352v1 · §§15–16, Theorem J
found: 2026-12-26
---

## Statement

PROVED in the discrete moment setting. Take distinct complex u, a nonempty finite set or a sequence tending to zero, with nonzero complex weights $w_u$ of finite absolute sum. Define $H_n(z)=\sum_u w_u(1-u+uz)^n$, $R=\sup_u(|u|+|1-u|)$, $\eta=(3+4i)/5$ and $z_n=(1-1/\lceil\sqrt n\rceil)\eta^n$. For integers $1\le h_N\le N$ tending to infinity,
$$\lim_N(1+\max_{N-h_N<n\le N}|H_n(z_n)|)^{1/N}=R.$$

## Why it works

CHECKED. The triangle inequality gives the upper bound and settles R=1. Fix $1<b<R$. Only finitely many profiles can reach b. On a subarc the top modulus is strictly above b, separated from all different profiles, since two distinct trigonometric polynomials for squared moduli have finitely many crossings. Coincident profiles have the same $u-|u|^2$, so the only distinct partner is $v=1-\bar u$. Off the circle the squared-modulus difference is $(2\Re u-1)(|z|^2-1)$. The inward move splits the pair by order $n^{-1/2}$. Raising to power n suppresses the loser by $e^{-c\sqrt n}$, and summability bounds the rest. The rotation is irrational since a root of unity would make $6/5=\eta+\bar\eta$ an algebraic integer. A finite subcover by backward translates of the arc gives a visit within bounded distance of every late N. Let b tend to R.

## Limits

Combine identical nodes and delete canceled weights first. Full-circle evaluation without radial offset can leave ties. One reading still uses moments up to n. I did not verify the Dirichlet zero representation that supplies the weights.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Failed on a positive transfer spectrum normalized into [0,1]. Every such node has radius one regardless of its distance from the vacuum.
- Dirichlet GRH (2026-12-26) · The source uses this to compress the test at fixed modulus. A subexponential bound from the prime side remains a separate problem.
