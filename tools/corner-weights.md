---
name: Opposite corner weights for difference covers
does: Gives the exact product cost of measuring all signed grid displacements with two sets of marks.
use_when: Pair counting misses a boundary penalty that multiplies across coordinates.
kind: counting
field: Additive combinatorics
status: proved
checked: Codex verified the one-coordinate slack, tensorization and matching construction by hand. No replay of the deposited formalization.
source: https://doi.org/10.5281/zenodo.25648769 pp. 1–2, two-set lower bound and one-set limit
found: 2026-12-26
---

## Statement

**PROVED.** Let \(G=\prod_{i=1}^d\{0,\ldots,N_i\}\) for positive integers \(N_i\). For \(A,B\subseteq G\) covering \(A-B=G-G\), the minimum of \(|A||B|\) is \(\prod_i2(N_i+1)\). For equal \(N_i=N\) the least size \(F_d\) for \(A=B\) satisfies \(\lim_{d\to\infty}F_d^{1/d}=\sqrt{2(N+1)}\).

## Why it works

**CHECKED.** A point splits unit mass among sign strings by taking coordinate weights \(x_i/N_i\) for plus and \(1-x_i/N_i\) for minus, multiplied over coordinates. Call the mass sent from \(A\) to \(s\) by this rule \(W_s(A)\). For each displacement of strict sign \(s\) use one distinct pair \(x,y\). For \(x_i>y_i\) the excess of the opposite-corner product over \((x_i-y_i)/N_i\) is \(y_i(N_i-x_i)/N_i^2\). Reverse for negative signs. Thus \(W_s(A)W_{-s}(B)\ge\prod_i(N_i+1)/2^d\). Sum the square roots over signs and apply Cauchy–Schwarz.

Give one set the two endpoints and the other the full interval independently on each axis. This realizes every displacement including zeros. Balance the two types across axes and take the union for one ruler. Its size is at most \((N+3)(2N+2)^{d/2}\), enough for the limit.

## Limits

Do not count displacements with zero coordinates in several orthants. Cyclic differences lack the ordered boundary needed for the scalar slack.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), failed for periodic differences.** A winding displacement has multiple representatives with incompatible order. Cutting the torus introduces a seam.
- **ARGUED · Sparse ruler asymptotics (2026-12-26), open for further use.** The proof fixes side length. It does not determine the sharp one-dimensional large-length constant.
