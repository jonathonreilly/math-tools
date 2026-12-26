---
name: A common spectral list forced by shared zeros
does: Force a fixed finite set of nontrivial frequencies to carry mass for every member of a family.
use_when: Many positive-definite functions vanish on the same set, but their allowed spectral supports move.
kind: rigidity
field: Additive recurrence over function fields
status: proved
checked: CHECKED by reader for the nonatomic contribution, a sharper cardinality bound and the finite-error variant. The group classification input was not checked.
source: §7 spectral concentration https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Margulis-Platonov-conjecture-over-global-function-fields-October-5-2026/margulis-platonov-global-function-fields.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Margulis-Platonov-conjecture-over-global-function-fields-October-5-2026/build/paper/07-recurrence.tex#L35-L108 | §7 odd characteristic https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Margulis-Platonov-conjecture-over-global-function-fields-October-5-2026/margulis-platonov-global-function-fields.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Margulis-Platonov-conjecture-over-global-function-fields-October-5-2026/build/paper/07-recurrence.tex#L190-L280
found: 2026-12-26
---

## Statement

PROVED · Let \(G\) be countable discrete abelian, \(\Omega\) countable, \(v:\Omega\to G\), and \(\mathbb E_j\) finitely supported probability averages on \(\Omega\) for which \(\mathbb E_j\chi(v)\to0\) for every nontrivial character. Suppose \(\Omega\setminus E\ne\varnothing\). For each \(x\notin E\) let \(a_x\in G\) and let \(\nu_x\) be a positive measure on \(\widehat G\) of mass \(0<\delta\le1\) with \(\nu_x(\{1\})\ge\delta^2\). Suppose
\[
 F_x(y)=\int\chi(v(y)-a_x)\,d\nu_x(\chi)=0\quad (y\in E).
\]
Then the complement has lower density at least \(\delta\). If \(E\) has density tending to \(d>0\) along any subsequence, some finite \(\Lambda\subset\widehat G\setminus\{1\}\) has \(\nu_x(\Lambda)\ge d\delta^2/2\) simultaneously for every \(x\notin E\).

## Why it works

CHECKED · The mean of \(F_x\) tends to its trivial mass and \(|F_x|\le\delta\). Pass to a further subsequence for the coefficients \(c_\chi=\lim\mathbb E_j1_E\chi(v)\) at the countably many atoms of all measures, including \(1\). Each finite character Gram matrix tends to identity. Bessel gives \(\sum|c_\chi|^2\le d\), so the nontrivial list where \(|c_\chi|\ge d\delta/2\) has at most \(4/(d\delta^2)\) members. The nonatomic part contributes zero even against \(1_E\). Its averaged Fourier square tends by dominated convergence to its product measure of the diagonal, zero. The remaining atomic sum vanishes, yet the trivial term contributes at least \(d\delta^2\) and the off-list nontrivial terms cost at most \(d\delta^2/2\).

PROVED · When \(\nu_x\) is supported on the annihilator of a moving line, show each fixed nontrivial character annihilates that line only for a density-zero parameter set. A finite union cannot contain the complement. Thus \(E\) is either everything or negligible.

## Limits

CHECKED · In a finite group with uniform \(v\), the argument is exact without subsequences. If instead \(|\mathbb E1_E F_x|\le e\), then \(\nu_x(\Lambda)\ge d\delta^2/2-e\). An error comparable to the trivial contribution destroys the conclusion. Approximate orthogonality on a growing set needs a Gram norm bound.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, untested. For a finite abelian group of commuting twists one can test a common suppressed set of twisted correlations. Check the trivial mass and a moving support constraint first. A fixed finite center cannot furnish an increasing family of avoiding supports by itself. A neutral excitation invisible to every twist defeats a full-gap conclusion.
- Polynomial recurrence for sparse sets (2026-12-26) · ARGUED, open as a transfer. Look for a shared forbidden set with different annihilators for different base points.
