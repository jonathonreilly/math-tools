---
name: Cell variance without diagonal sampling
does: Bound discrepancies of conditional laws by distinct-pair overlaps even with infinitely many singleton levels.
use_when: A shared kernel is additive off the diagonal and integrating the usual diagonal correction would diverge.
kind: concentration
field: Discrete geometry
status: proved
checked: Codex checked both marginals, the small-cell constants and the giant-complement sign by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-weak-pinned-planar-distance-theorem-September-23-2026/paper.pdf (Nested partitions and off-diagonal variance, §§3 and 5) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-weak-pinned-planar-distance-theorem-September-23-2026/build/sections/variance.tex#L1-L156
found: 2026-12-28
---

## Statement

PROVED, with the arithmetic application separated out. On \(n\ge2\) points with uniform law \(\alpha\), integrate cell occurrences \(C\) with a nonnegative measure \(I\), retaining repeats. Suppose
\[
 I[1_C(x)1_C(y)]=b+s(x)+s(y)\quad(x\ne y)
\]
is finite. Let \(\pi\) be the uniform distinct ordered pair law, \(W=I[\pi(C^2)]\) and \(W_s\) its part on \(m=|C|\le n^{1-c}\). Take fixed nonnegative weights of sum at most one on finitely many uniform subset laws \(\nu_B\), \(k=|B|\ge n^\gamma\), \(0<c<\gamma\le1\), with weighted mean \(\mathbb E\nu_B\le M\alpha\). Set \(p=\nu_B(C),a=m/n\). Then
\[
 I\mathbb E\left[(p-a)^2 1_{m>n^{1-c}}+p^2 1_{m\le n^{1-c},\,kp\ge2}\right]
 \le 8(M+1)(n^{c-\gamma}W+W_s).
\]

## Why it works

Draw \(X\) uniformly from \(B\). For the mixed law \(R\) choose \(Y\) uniformly in \(B\setminus\{X\}\) with probability \(k/n\), otherwise uniformly outside \(B\). Omit the outside branch when \(k=n\). Each inside point receives \((k-1)(1/k)(k/n)/(k-1)=1/n\), and each outside point also receives \(1/n\). Let \(P_B\) be the distinct pair law within \(B\). Then \(P_B-2R+\pi\) has zero combined marginals and annihilates the overlap.

CHECKED. Its mass on \(C^2\) is
\[
 H=(p-a)^2+(2k/n-1)p(1-p)/(k-1)-a(1-a)/(n-1).
\]
On large cells the mean correction costs at most \(2(M+1)n^{-\gamma}a\le4(M+1)n^{c-\gamma}\pi(C^2)\). On smaller cells of size at least two use \(P_B(C^2)\ge p^2 1_{kp\ge2}/2\), \(R(C^2)\le ap\), \(a^2\le2\pi(C^2)\). Singletons give \(H=0\) before integration. Integrate, then double.

PROVED construction in §3. For injective number-field coordinates, use equivalence at log depth \(-\log|x-y|_v\) at finite places. At complex places use nested square grids with uniform angle, uniform dyadic log phase, and uniform compatible shifts (random parent bits). The smallest shared side divided by separation has a pair-independent law, with separation probability at side \(l\) at most \(\sqrt2|x-y|/l\). Thus mean log error is constant. CITED product formula cancels the raw depths with local-degree weights. Replace each cell \(G\) of mass above half by its complement. The overlap change is \(1-1_G(x)-1_G(y)\). Subtract the coarse ray on which a giant exists before integrating raw depths. This leaves the required additive kernel, including repeated complements.

## Limits

The small-cell overlap needs its own estimate. The exact identity can tolerate a residual \(e(x,y)\) bounded by \(\epsilon\) off diagonal at extra cost \(8\epsilon\), by total variation at most four and doubling (CHECKED). A per-level error cannot be substituted without integration. The small-cell estimates for the distance graph were not independently verified.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, open diagnostic. On a finite sample of boundary states test gauge-invariant cell features against differences of conditional and ambient pair laws. A nonzero four-point alternating sum on distinct states bounds the uniform additive-fit error from below by a quarter of its magnitude. Kill this approach if the residual stays large on the physical scale or the small-cell overlap carries most of the mass. No Wilson identity providing additivity is known here.
- Pinned distances in the plane (2026-12-28) — ARGUED, test smaller distance fibers by comparing their size exponent with the smallest controllable cell cutoff. The bound loses its gain at \(c=\gamma\).
