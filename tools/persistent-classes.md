---
name: A variance budget for matched updates and persistent classes
does: Bound the sum of correlated update variances and first-merge cross terms independently of the number of updates.
use_when: A common translation controls many tests, and pruning a connecting label would otherwise let an old pair be counted again.
kind: multiscale
field: Metric Diophantine approximation
status: proved
checked: CHECKED by reader for the cap, orbit average, explicit factor three and splitting counterexample. Arithmetic and history-partition estimates are not checked.
source: §5 matching https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-weak-inhomogeneous-Duffin-Schaeffer-conjecture-September-25-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-weak-inhomogeneous-Duffin-Schaeffer-conjecture-September-25-2026/build/sections/tables.tex#L208-L275 | §5 variance budget https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-weak-inhomogeneous-Duffin-Schaeffer-conjecture-September-25-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-weak-inhomogeneous-Duffin-Schaeffer-conjecture-September-25-2026/build/sections/tables.tex#L451-L535 | §5 tight pairs https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-weak-inhomogeneous-Duffin-Schaeffer-conjecture-September-25-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-weak-inhomogeneous-Duffin-Schaeffer-conjecture-September-25-2026/build/sections/tables.tex#L574-L664
found: 2026-12-26
---

## Statement

PROVED · Finite form. Nonnegative labeled masses form classes \(A\) of fixed width \(r_A>0\) within a class. Write \(m_A\) for class mass, \(L=\sum r_A m_A\), \(E=\sum r_A m_A^2\). Start empty, insert new singletons with total inserted \(L\) at most \(W\), keep class masses at most \(N\). Deletions restrict old classes to survivors **without splitting**. Mergers combine classes of equal width. At each update a finite group permutes old classes preserving widths and old masses. For every old \(A\) the actual post-update mass \(Y_A(g)\) on the transported class \(gA\), counting vanished labels as zero, satisfies \(\mathbb E_g Y_A(g)=m_A\) under uniform \(g\). Compute this before any mergers. Then
\[
 \sum_{\rm updates}\sum_A r_A\operatorname{Var}_gY_A(g)
 +\sum_{\rm mergers}\sum_{\substack{A\ne B\\\text{merged together}}}r_A m_A m_B
 \le 3NW .
\]
The second sum uses ordered distinct classes immediately before each merger.

## Why it works

PROVED · For a common success probability \(p\) split two lists of raw weights by fractional matching of total size the smaller load. A matched portion of size \(b\) replaces masses \((pb,(1-p)b)\) by \((Sb,(1-S)b)\) with \(S\in\{0,1\}\) of orbit mean \(p\). Unpaired positives become \(Sb\), unpaired negatives keep \((1-p)b\). Use the same coupling on translates. Total load never exceeds the larger raw load. This cap is per common cell and mask, extended by averaging masks with probability weights. When a kernel sees identical entries for both ends of a link, its signed increment cancels exactly, including correlated tests.

CHECKED · Summing squares over the full group counts each post-class once on average, so the actual change of \(E\) equals the stated variance sum. Each merger contributes precisely its ordered cross terms. First mass is conserved by updates and mergers. Deleting mass \(d\) costs at most \(2Nrd\) in energy. The final energy is at most \(NW\), total deletion cost at most \(2NW\), and births add nonnegative energy.

## Limits

CHECKED · Repeatedly splitting a unit mass into two half-masses and rejoining would earn \(1/2\) per cycle for free. Merging overlapping cells of different widths, or capping individual labels without capping the class, also invalidates the argument. Covariance outside the range of exact kernel cancellation needs separate estimates.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, open. Use normalized positive boundary weights and a common translation of the block origin. Track any labels previously linked across a seam as one class. Test that the class cap and the first mass are uniform under refinement. The estimate controls a sum of changes only. A stationary nonmixing degree of freedom has zero change. See the test in coverage.
- Inhomogeneous shrinking targets for rotations (2026-12-26) · ARGUED, untested. Check whether histories can be kept in cells shorter than the overlap radius without deleting most first mass.
