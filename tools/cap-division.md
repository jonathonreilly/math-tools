---
name: Dividing a cap test by its occupancy
does: Bound the size of a balanced unit-vector family under all subset inequalities without assuming equal axial projections.
use_when: A random cap selects unequal fractions and a mixed term prevents averaging the squared bound.
kind: bound
field: Branched optimal transport
status: proved
checked: Division, Jensen direction and complement test by hand (Codex)
source: https://hexagonmath.org/2612.08064v1 §4, equation (4.1), p. 6
found: 2026-12-26
---

## Statement

PROVED. Let $d\ge2$, $1/2<p<1$, $a=1-p$. Suppose unit vectors $e_1,\ldots,e_n\in\mathbb R^d$, $n\ge2$, obey $\|\sum_{i\in I}e_i\|\le |I|^p$ for every subset with equality on the whole set. For $v$ uniform on the sphere, $0<h<1$, put $\tau=\Pr(v_1\ge h)$ and $U=n^{2a}-1$. Then
\[
 \frac{U^2}{U+2a}\le\frac{\tau^{-2a}-1}{h^2},\qquad
 U\le 2a+\frac{\tau^{-2a}-1}{h^2}.
\]

## Why it works

CHECKED. Write the mean as $bu$ with $b=n^{-a}$ and $u$ unit, $z_i=e_i-bu$. Omitting one index gives $\langle u,e_i\rangle\ge pb$. The mean squared residual is $1-b^2$, each square at most $1-b^2+2ab^2$, so mean length $\ell\ge(1-b^2)/\sqrt{1-b^2+2ab^2}$. Select $\langle v,z_i\rangle\ge h\|z_i\|$ and let $X=|I|/n$, $Z=\sum_I z_i/n$. Divide the squared subset bound by $X$, using zero at zero. Then
\[
 2b\langle u,Z\rangle+\|Z\|^2/X\le b^2(X^{2p-1}-X).
\]
The first term has mean zero since all residuals have equal selection probability. Apply Cauchy–Schwarz to $\tau h\ell\le\mathbb E\langle v,Z\rangle$, then Jensen to the concave power. Substitution gives both bounds.

## Limits

The all-subsets hypothesis is stronger than a pairwise angle restriction. For $h=t/\sqrt d$, first send $d\to\infty,a\to0$ at fixed $t$, then $t\to\infty$. The paper gets upper constant one on $U/(ad)$. I did not check all uniform estimates of the matching random construction.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No use seen. A transfer operator with positive trace has no evident saturated bound for every subset of excitation directions.
- High-dimensional spherical codes (2026-12-26) — ARGUED. Test the subset norm on the cap itself before trying to import this bound from pairwise constraints.
