---
name: Recovering a top coefficient before a many-to-one pushforward
does: Detect a nonzero stratum by a finite character test even when complex measures cancel on the image.
use_when: All tests share a determinantal factor and multiplication by characters can be implemented on the test side.
kind: comparison
field: Harmonic analysis and the Arthur filtration
status: proved
checked: CHECKED by Codex for the coefficient inequality, the series majorant and the boundary rank argument.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Rationality-of-the-Canonical-Unramified-Arthur-Filtration-September-24-2026/paper.pdf §6, inversion of the common density and detection of a maximal stratum, §7, separation
found: 2026-12-26
---

## Statement

**PROVED mechanism.** Let $K$ be a compact group with probability Haar measure. For a finite vector $(c_P)$ suppose each label $Q$ has a continuous test density $F_Q=\sum_P c_P f_{QP}$ with $\int f_{QP}=\delta_{QP}$. Tests measure the pushforward under any measurable map into a spectral set $B$ of
$$p(k)h(k)F_Q(k)\,dk,\qquad p(k)=\prod_j\det(1-\epsilon_j A_j(k))^{\eta_j}.$$
Here the product is finite, $\epsilon_j,\eta_j\in\{1,-1\}$, and $A_j$ are continuous complex matrices of sizes $d_j$ with spectral radii bounded by $\rho_j<1$. Assume admissible $h$ include linear combinations of products of traces on exterior and symmetric powers of the $A_j$. Other strata must contribute zero mass on $B$ for these tests. Every nonzero $c_Q$ gives a finite test with nonzero mass on $B$. No injectivity of the pushforward or positivity is needed.

## Why it works

**PROVED.** Expand $1/p$ factor by factor. A determinant is a finite alternating exterior sum. The reciprocal determinant is the sum of symmetric traces with the appropriate signs. Their absolute values are bounded by $\binom{n+d_j-1}{d_j-1}\rho_j^n$, summable by the binomial theorem. Tensor the test with a dual to insert the resulting finite products. Haar averaging on Hom spaces between matching fixed simples gives the delta integral.

**CHECKED.** For a truncation $h$ the error in total mass is at most $\|1-ph\|_\infty\|F_Q\|_1$. Make it smaller than $|c_Q|$. Some individual summand then detects the class. In the paper a reductive subalgebra has a stable complement. On passing to an orbit boundary, adjoint rank on the subalgebra strictly drops and rank on the complement cannot increase. Thus the ambient orbit changes too. Separation of the corresponding compact sets and realization of all tests as compact objects use further arguments not verified here.

## Limits

**CHECKED.** Each reciprocal factor has absolute series budget at most $(1-\rho_j)^{-d_j}$. The bound can diverge even for one scalar approaching one. A zero of $p$ on an atom could hide that atom entirely. The result detects mass and supplies no uniform lower bound for it.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, worth a bounded test. For an SU(2) holonomy $U$ and $0\le t<1$, try removing $\det(1-tU)$ by symmetric characters before averaging a seam observable. At $U=I$ any inverse costs $(1-t)^{-2}$ in sup norm. Reject a uniform sup-norm argument if $t\to1$ without compensation. No such factorization of the Wilson excess is established. For singular factors see the local derivations [commutator-cut](commutator-cut.md) and [edge-harmonics](edge-harmonics.md).
- Generalized Ramanujan (2026-12-26) — ARGUED, open beyond the source setting. Look for disjoint compact strata and realizable test multipliers before using signed Hecke moments.
