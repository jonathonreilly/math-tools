---
name: Common pressure subtraction for compact thermal spectra
does: Obtain a single subsequence of discrete heat spectra for every positive shape and propagate rank-one collapse across shapes.
use_when: Cubic excess pressures are locally bounded but the number of states and ground energy depend on the regulator.
kind: rigidity
field: Statistical mechanics
status: proved
checked: Codex checked the tail estimate, uniqueness and rank-one propagation by hand. No Wilson input certified.
source: https://zenodo.org/records/25653821/files/01_The_Yang_Mills_Mass_Gap.pdf?download=1 (Paper I pp. 25–27, Theorem 3)
found: 2026-12-26
---

## Statement

PROVED. On grids of spacing \(a\downarrow0\), let a positive symmetric four-period array admit for each spatial triple \(Y\) a representation \(Z_a(t,Y)=\sum_i\lambda_{i,a}(Y)^{t/a}\) at all positive grid times of at least two steps, with nonnegative eigenvalues and finite sums. Use \(|Y|\) for the spatial volume. Suppose \(p_a=(t|Y|)^{-1}\log Z_a\), minus one number \(c_a\) per grid (the source takes a parent cube pressure), is uniformly bounded in absolute value on cubes over every compact subinterval of positive side lengths. Then along one subsequence these differences converge locally uniformly in all positive sides to \(p_*\), using multilinear interpolation in reciprocal lengths. For every \(Y\)
\[
 \exp(t|Y|p_*(t,Y))=\sum_i e^{-t\omega_i(Y)}.
\]
The ordered energies are bounded below, locally finite with integer multiplicities and may form a finite list. On every sequence \(Y_a\to Y\) the levels \(-a^{-1}\log\lambda_{i,a}(Y_a)+|Y_a|c_a\) converge coordinatewise, padding with infinity. Either every triple has at least two levels counting multiplicity, or all have one and the pressure is constant.

## Why it works

CHECKED. Monotonicity by power norms bounds each rectangle between cubes. The perspective of convex log-sum-exp gives separate reciprocal convexity. Secants on slightly enlarged compact sets give interior equicontinuity. For the shifted sums \(S_a\), \(S_a(2t)/S_a(t)\le e^{-t\omega_{0,a}}\le S_a(t)\). Extract a coordinatewise sublimit. Times \(u_a\to t/2\) bound the tail above \(K>0\) at \(t_a\to t\) by \(e^{-(t_a-u_a)K}S_a(u_a)\). Thus no heat weight is lost. Repeated large-time extraction of the first energy and coefficient gives uniqueness, so no shape-specific choice of subsequence remains.

If a triple \((u,v,w)\) has one level, pressure there is constant in time. For \(u'>u\) monotonicity bounds the new pressure above by this constant and symmetry gives equality at \(t=u\). Hence equality for \(0<t<u\). Separate analyticity of the positive heat sum extends equality first in time, then in the changed side. Repeat in each coordinate.

## Limits

ARGUED. Separate subtraction of a vacuum eigenvalue at each shape can destroy symmetry. Multiple equal ground levels count as multiple levels. This proves neither a local field limit nor its infinite-volume gap.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Check uniform cubic bounds for a single bare trajectory before combining spectra on different volumes. An unbounded small-side excess on a fixed compact interval kills this use. Even a twofold degenerate zero-energy list passes compactness. Open as a consistency check.
