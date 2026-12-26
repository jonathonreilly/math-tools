---
name: Separating even spin laws through one tilted edge
does: Distinguish two full-support even laws by varying all bond fields while reading just one bond.
use_when: Edge supports obey parity constraints that cannot split as a Cartesian product.
kind: rigidity
field: Ising models
status: proved
checked: Multiaffine factor argument and an articulation obstruction by hand (Codex)
source: https://hexagonmath.org/2612.08058v1 Appendix A, Lemma 8, pp. 15–16
found: 2026-12-26
---

## Statement

PROVED for a cube in dimension at least two. CHECKED formulation. On a finite connected graph with at least one edge, suppose the edges form a single equivalence class under lying on a common simple cycle and transitive closure. For two distinct probability laws on vertex signs with full support and invariant under simultaneous reversal, choose any edge $e$. Tilt each by $\exp(\sum_f s_f X_f)$, $X_{ij}=\sigma_i\sigma_j$. The expectations of $X_e$ differ for almost every real field vector $s$ in Lebesgue measure.

## Why it works

The edge law determines the even spin law. Its generating polynomial $P=\mathbb E\prod_{X_f=1}u_f$ is multiaffine. A nontrivial factorization would partition variables with Cartesian support. On a cycle crossing the partition choose spins with exactly two negative cycle edges, one on either side, and splice with the all-positive pattern. One negative edge violates cycle parity. Thus $P$ is irreducible. Equal responses at $u_f=e^{2s_f}$ would give $Q\partial_e P=P\partial_e Q$. Since $P$ cannot divide its derivative, it divides $Q$. Degrees and normalization at one give equality. The nonidentity analytic difference has null zero set.

## Limits

Positivity on all spin assignments is essential to the splice. On a tree independent edge laws can differ away from the observed bond for every tilt. I did not check the infinite-volume disintegration.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. An SU(2) analogue would require an irreducible generating function for the chosen local tests. Even exact injectivity lacks a uniform separation constant. No immediate use.
- Edwards–Anderson pure-state multiplicity (2026-12-26) — ARGUED. Test whether removing a finite set of couplings leaves a law independent of their continuous resampling. Without that property the null-set step fails.
