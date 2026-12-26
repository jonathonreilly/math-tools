---
name: Perturbing a destabilizing flag by graded slopes
does: Reduce exterior-power semistability to numerically semistable submodules and lower ranks.
use_when: An unstable subspace defeats a direct invariant bound, while the functor splits on filtered pieces.
kind: algebraic
field: Arakelov geometry
status: proved
checked: Perturbation direction and first-order slope inequality by hand (Codex)
source: https://hexagonmath.org/2612.08047v1 §§2–3, Lemmas 9–10 and Proposition 4, pp. 4–7
found: 2026-12-26
---

## Statement

PROVED. Work over the integers of a fixed number field $E$ with finite projective modules, positive Hermitian metrics at infinity respecting conjugation, quotient and subspace metrics, and Gram determinant exterior metrics. Degree is the normalized Arakelov degree of the determinant. For a determinant line $\mathfrak a e$ this is $(-\log N\mathfrak a-\sum_{v\mid\infty}[E_v:\mathbb R]\log\|e\|_v)/[E:\mathbb Q]$. Slope is degree divided by rank. Semistability means no nonzero saturated submodule (torsion-free quotient) has larger slope.

Fix rank $n\ge2$ and $1\le c<n$. Assume every exterior power of a semistable object of smaller positive rank is semistable. Assume for every rank-$n$ object $U$ and numerically semistable nonzero proper saturated $F\subset\wedge^c U$ that $\deg F\le(c\,\mathrm{rk} F/n)\deg U$. Here numerical semistability means that for every basis of $U_E$ assigned real weights of sum zero, the induced total weight on $F_E$ is nonpositive. Give a wedge the sum of its weights, take descending spans above each threshold, intersect with $F_E$ and sum the jump weights with multiplicity. Then $\wedge^c U$ is semistable for every semistable $U$ of rank $n$.

## Why it works

PROVED. For unstable $F$ minimize mean quotient weight on $Q=\wedge^cU/F$ over centered flags of root-mean-square norm one. The minimum $c_0<0$ exists since only finitely many patterns of independent sets of projected basis wedges occur. Refine a minimizer by canonical decreasing slope filtrations of its graded lattices and perturb weights $p_i$ by $\epsilon r_i$ using these slopes. The new mean quotient weight $N(\epsilon)$ is at most $c_0+\epsilon\mu(Q)$. At a tied leading weight the graded map from tensor products of smaller exterior powers is contractive and respects the slope filtrations. A nonzero determinant term matches any projected basis to quotient coordinates with lexicographically no smaller weights.

CHECKED. Center the perturbation by subtracting $\epsilon\mu(U)$. Summation by parts on the original flag gives $\sum p_i r_i\le0$ by semistability of $U$. The centered norm is at most $1+O(\epsilon^2)$. Since the minimum is **negative**, $N(\epsilon)-c\epsilon\mu(U)\ge c_0-O(\epsilon^2)$. Combining and dividing by positive $\epsilon$ proves $\mu(Q)\ge c\mu(U)$.

## Limits

CITED tensor-product semistability is needed on graded pieces. I did not verify that theorem, the rank-five orbit certificates or lower-rank inputs. Small invariant norms still have to be proved on the semistable locus.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use. No exact graded splitting of an interacting Wilson measure or slope condition giving the sign has been identified.
- André's exterior-power question (2026-12-26) — PROVED reduction. For rank six first test the required invariant inequality on the middle subspaces, where lower-rank induction no longer helps.
