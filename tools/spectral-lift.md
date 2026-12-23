---
name: Simultaneous spectral lift from relative slope control
does: Converts inverse logarithmic continuity of approximating branches into one inverse Hölder map on a whole limit set.
use_when: Each energy has many possible lifts and no continuous branch selection is available.
kind: local-to-global
field: Spectral theory
status: proved
checked: Codex checked the log-log integration and compact selection using product compactness
source: https://hexagonmath.org/2612.05867v1 §9.5, equations (T18)–(T22), pp. 47–49
found: 2026-12-22
---

## Statement

PROVED · Suppose \(S,T\subset\mathbb R\), \(J\) a compact interval, \(e,k\) Lipschitz on \(J\) with constants \(A,B\), \(|k|\le\delta\). For each \(n\) take noncrossing distinct \(C^1\) graphs \(g\) on \([-\delta,\delta]\) with \(|g|\le16,\ |g'|\le L\) and pairwise
\[
 |g'-f'|\le C|g-f|\log(32/|g-f|).
\]
Each graph intersects \((e,k)\), meaning \(e(u)=g(k(u))\). Every \(E\in S\) is a limit of \(g_{n,E}(0)\) along the full sequence. Assume each accumulation point of corresponding intersection parameters lies in \(T\). Then for \(\gamma=e^{-C\delta}\) some \(F:S\to T\cap J\) satisfies
\[
 |E-E'|\le32^{1-\gamma}((A+LB)|F(E)-F(E')|)^\gamma .
\]
In particular \(\gamma\dim_H S\le\dim_H T\).

## Why it works

CHECKED · For a positive separation \(d\), \(|(\log\log(32/d))'|\le C\). Integrate from height zero to \(k(u)\). At that common height, two intersecting graphs differ by at most \((A+LB)|u-v|\), using the second graph to bridge the height difference. The estimate is also true for identical graphs. Choose all intersections as one point of \(J^S\) at each \(n\). A cluster point of the sequence in the product topology exists by compactness of the nested tail closures. Each pairwise inequality is closed and passes to this common limit. The paper uses one ultrafilter. Apply the dimension inequality to the inverse on the image.

## Limits

Separate subsequences for different energies need not preserve comparisons. Uniformity in \(n\) and return of all accumulation points to the target are essential. The source proves these by substantial additional arguments I did not audit.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct route seen. This comparison propagates relative spacing of ordered branches. A gauge-theory trace needs control of their number and degeneracies even if levels do not cross.
