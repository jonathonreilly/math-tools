---
name: Exact local covering kernels from separate deck modes
does: Converts finitely many Novikov contractions into compatible finite covers with precisely prescribed local restrictions.
use_when: Local nonconstant modes must all extend but simultaneous interpolation across different characters is unavailable.
kind: local-to-global
field: Algebraic topology
status: proved
checked: Codex checked specialization, level propagation and why separate restriction surjectivity suffices.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Virtual-compact-specialness-of-hyperbolic-one-relator-groups-September-25-2026/paper.pdf §15.2–15.3, scalar specialization, level cohomology and local annihilators
found: 2026-12-28
---

## Statement

**PROVED for the paper's levels. CHECKED sufficient formulation.** Suppose $S$ acts without inversions on a tree graded by integer vertex levels and edges between consecutive levels. Assume finitely many orbits per level, and that $S$ preserves the grading. Take finitely many integral characters $\chi_j$ on $S$. Choose a prime $\ell$ and a finite field $k$ containing all $\ell$th roots, of characteristic different from $\ell$. Require that every vertex and edge stabilizer $M$ surjects via each $\chi_j$ modulo $\ell$. For every $j$ and every nonidentity $\ell$th root $\lambda$, use the one-dimensional module with action $\lambda^{\chi_j}$. Require finite-dimensional stabilizer $H^1$, and that restriction from each vertex stabilizer to the product of the incident edge stabilizers in either one direction, modulo that stabilizer and with actual attaching maps, is an isomorphism on $H^1$.

Write $S_j=\ker(\chi_j\bmod\ell)$ and $M_j=M\cap S_j$. Let $V_j$ be the kernel of averaging the deck action on $H^1(S_j;k)$ with trivial coefficients, and $V_{Mj}$ the analogous local space. These are additive characters into $k$. Then
\[
 N=\bigcap_j\{s\in S_j:v(s)=0\text{ for every }v\in V_j\}
\]
is normal of finite index in $S$, and $M\cap N$ is **exactly** the same construction with $M_j,V_{Mj}$. Any larger group normalizing $S$ and permuting the characters by conjugation normalizes $N$.

## Why it works

**PROVED.** The scalar isomorphisms can be supplied by finitely many finite free group-ring mapping cones realizing those restrictions (via dual chains) and contracted in the corresponding integral Novikov completions. Sum each series over equal heights to land in $\mathbb Q((t))$. Matrix ranks descend to $\mathbb Q(t)$ by minors. Clear denominators of rational contractions and include the polynomials at $t^{-1}$. Choose a prime $\ell$ avoiding their nontrivial root orders and preserving required nonzero character evaluations. Bézout against the cyclotomic polynomial then excludes only finitely many residue characteristics. Extend the finite field to contain all the roots. Uniformity here requires finite data representing all local cones and evaluations.

**CHECKED.** Nontrivial local characters kill $H^0$. The CITED cohomology sequence of the tree identifies global twisted $H^1$ with compatible tuples of vertex classes. Both restriction maps between adjacent level products are isomorphisms, so any single level determines the whole tuple in both directions, using products even for infinitely many levels. Consequently restriction onto an individual stabilizer is surjective. By finite-index Shapiro and character decomposition, the sum of the nontrivial modes is $V_j$, with the identical indexing locally since $M$ sees the full deck group. Thus $V_j\to V_{Mj}$ is onto separately for each $j$, and each $V_j$ is finite-dimensional. Taking annihilators and then intersecting gives equality without simultaneous extension across $j$.

## Limits

A proper local deck image can turn nontrivial global characters into trivial ones. If a degree-zero term survives, the tree sequence can add classes. Infinitely many unrelated local contractions give no uniform avoidance list.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), no direct use.** Exact Fourier-mode extension would require no extra global classes. A periodic direction has a cycle where this proof uses a tree. Already transporting around one cycle imposes a return constraint.
- **PROVED · Cubulation of filled rows (2026-12-28), worked.** The resulting exact graph covers allow the [sparse cut construction](deck-forest.md). A deeper cover alone can lose its conclusion.
