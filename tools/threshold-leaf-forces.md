---
name: One system of tree forces across distance thresholds
does: Lower-bound every realization of a full tree by integrated spectral work on terminal clusters.
use_when: A different partition is useful at each distance, but independent dual certificates cannot simply be added.
kind: bound
field: Euclidean network geometry
status: proved
checked: CHECKED by Codex on the cut norms, simplex work identity and integrated distance budget.
source: https://hexagonmath.org/pdf/2612.08162v1 pp. 3–7, (2.1)–(2.4), Proposition 3.2, §6
found: 2026-12-26
---

## Statement

PROVED. Let \(p_1,\dots,p_n\) be distinct Euclidean points, \(n\ge2\), and \(T\) an abstract tree with these leaves and all other degrees three. For each \(t\ge0\) color the leaves by the connected components of the graph joining terminal pairs at distance \(\le t\). Form the Laplacian \(K_t\) on colors from unordered pairs \(i,j\) with weight \(2^{1-d_T(i,j)}\), ignoring same-color pairs. Every straight-edge realization with prescribed leaves and arbitrary internal positions has length
\[
 L\ge \frac1{\sqrt2}\int_0^\infty \operatorname{tr}\sqrt{K_t}\,dt .
\]

## Why it works

Give opposite unit forces to the sides of one cut. At each fork split \(g\) as \(g/2\pm\sqrt3\,u/2\) with a fresh orthogonal unit axis. The leaf forces \(f_i\) sum to zero, each edge cut has unit resultant, and distinct inner products are \(-2^{1-d_T(i,j)}\). Keep these vectors fixed for all \(t\).

Sum by color into rows \(G\), so \(GG^T=K_t\). Choose positions \(Z=(\sqrt{K_t})^\dagger G/\sqrt2\), zero for one color. CHECKED. \(ZZ^T\) is half the projection off constants, hence distinct rows have distance one, and \(\langle G,Z\rangle_F=\operatorname{tr}\sqrt{K_t}/\sqrt2\). Integrate each leaf's position in the common auxiliary space. A pair has coincident positions from its original distance onward. Its integrated distance therefore does not increase. Extend to internal vertices by the finite Kirszbraun argument of Lemma 2.2. Summing increments along tree paths bounds total force work by \(L\).

## Limits

The metric extension uses Euclidean geometry. The [deletion comparison](color-trace-deletion.md) and an orthogonal branch recursion on one leaf per color give a uniform constant. For \(k\ge2\) colors the work is at least \(C(k-1)+1-C\), \(C=\sqrt3/(4-\sqrt2)\). Integration of \(k-1\) gives MST length. I did not check the asymptotic matching examples or replay Lean.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct transfer. The Wilson pressure is not an infimum of Euclidean network lengths. Any proposed metric surrogate must first admit simultaneous 1-Lipschitz extension to internal sites.
