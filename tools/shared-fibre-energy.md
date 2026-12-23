---
name: Dyadic sharing of transport energy
does: Compare near and global conditional root mean squares for many marked particles at a sublinear cost in their number.
use_when: Short reversible paths fix a tag and the same intermediate state can only see a few nearby tags.
kind: multiscale
field: Probability on graphs
status: proved
checked: Codex checked the path congestion factor and summed the dyadic series by hand
source: https://arxiv.org/abs/2612.35417 Lemmas 12.1 and 13.1, pp. 30–32
found: 2026-12-22
---

## Statement

PROVED. On the discrete \(d\)-torus of side \(n\), fixed \(d\ge3\), \(N=n^d\), place a blank \(b\) and \(1\le k<N\) distinct labels \(x_i\) uniformly without replacement. An elementary move \(T_e\) exchanges the blank with its neighbour in direction \(e=\pm e_j\). Take any function \(G\) of these positions. Write
\[
 {\cal E}(G)=\frac{\sum_e\mathbb E|G\circ T_e-G|^2}{2(2d+1)}.
\]
Given \(x_i=x\), let \(a_i(x)\) be the root mean square of \(G\) conditional also on \(0<|b-x|_\infty\le\rho\) for fixed integral \(\rho\ge1\), and \(\bar a_i(x)\) the root mean square with no blank restriction. For sufficiently large \(n\),
\[
 N^{-1}\sum_{i,x}|a_i(x)-\bar a_i(x)|^2\le C_{d,\rho} N k^{2/d}{\cal E}(G).
\]

## Why it works

CHECKED. Compare successive ball averages at radii \(R,2R\). Couple blank positions by paths of length \(O(R)\) avoiding \(x\), using a bounded set of coordinate orders and two-step detours. A path is a bijection of conditional fibres. For fixed displacement, route type and step, invert the partial word. The label must be within \(O(R)\) of the intermediate blank, giving at most \(\min(k,CR^d)\) choices. With \(O(R^d)\) displacements, two ball denominators and squared path cost \(O(R^2)\), the scale cost after normalization is at most \(CN{\cal E}(G)R^{2-d}\min(k,R^d)\). Sum **square roots** before squaring. The two geometric sums meet at \(R=k^{1/d}\).

## Limits

The large-scale sum becomes logarithmic in dimension two. Conditional bijections and bounded multiplicity are essential. I did not audit the long-word and dense-sector comparisons used later for cutoff.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), untested. For several localized insertions, try sharing a translation Dirichlet cost in the three spatial directions. Kill it if the partial transports have unbounded Radon–Nikodym ratios, or if the \(N\) factor survives in physical units. No intrinsic nonabelian discrimination.
