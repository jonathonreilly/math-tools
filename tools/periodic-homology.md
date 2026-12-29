---
name: Saturating periodic homology maps by finite support
does: Forces level maps to be onto and detects a hidden relation when a free model already uses the available dimensions.
use_when: Injective edge contributions repeat in height inside a globally finite homology space.
kind: rigidity
field: Bass–Serre theory
status: proved
checked: Codex verified interval trimming, disjoint translates and the shortest-relation rank cost.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Virtual-compact-specialness-of-hyperbolic-one-relator-groups-September-25-2026/paper.pdf §5.2 and §5.4, restriction and period rule, §9.3–9.4 and §12.4
found: 2026-12-28
---

## Statement

**PROVED in the group setting. CHECKED general form.** Over a division ring let finite-dimensional $E_i$ inject into $V_i$ and $V_{i+1}$ for $i\in\mathbb Z$, with dimensions periodic in $i$. Write $C$ for the cokernel of the difference of the two maps on direct sums. Suppose $0\to C\to W\to K\to0$ is exact with $\dim W<\infty$ and $K$ a subspace of another direct sum over levels, stable under an invertible semilinear shift by some positive number of levels. Then both maps at every edge are isomorphisms, each $V_i$ maps isomorphically to $W$ and $K=0$.

In the paper a tree homology sequence gives $W=H_1(S;D_S)$ with $S$ a height kernel, $E_i,V_i$ the sums of edge and vertex stabilizer first homologies on one level, and $K$ the kernel in degree zero. Shift comes from a positive-height normalizer. Injectivity for each whole level is a separate hypothesis.

## Why it works

**CHECKED.** The quotient on any finite interval $[a,b]$ using its internal edges injects into $C$. Any exterior relation has finite support and its farthest edge must vanish by injectivity at that outer endpoint. The internal edge map is injective by the same trimming. Thus the interval dimension is
\[
 \dim V_a+\sum_{i=a}^{b-1}(\dim V_{i+1}-\dim E_i).
\]
Every nonnegative increment recurs periodically and the sum is bounded by $\dim W$. All increments vanish. Reverse direction for the other maps. Any nonzero vector in $K$ gives arbitrarily many independent, disjointly supported translates.

**PROVED use.** To verify joint injectivity after subgroup restriction the paper retains the induced module $D_U\otimes_{\mathbb Q U}\mathbb Q L$ inside $D_L$ by coset independence. Trim a finite filling at extreme generator columns in the large field. A nonzero pivot forces the coefficient to be zero **in the original module**. Retain the root column until the adjoining extreme column is cleared. Decomposing by double cosets now keeps distinct path orbits independent.

An additional test applies to a nontrivial quotient $F_r\twoheadrightarrow B$ with $\mathbb QB$ embedded in a division ring $D$. If $r-1$ independent classes survive in $H_1(B;D)$, the map is injective. Otherwise a shortest nontrivial relation has distinct proper prefix vertices and no cyclic backtrack. Its Fox chain contains a directed generator edge that cannot cancel. This supplies a nonzero boundary inside the $(r-1)$-dimensional kernel of the generator boundary, a contradiction.

## Limits

Direct sums matter. A constant bi-infinite sequence spans a shift-invariant line in a product. Merely bounding ranks cannot exclude two different orbits contributing the same class. I did not check all primitive row presentations or the entire iteration of folds.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), no direct use.** At fixed lattice spacing a spatial Hilbert space of compact-group links already has infinitely many independent representation sectors. First demand a finite dimension bound on an invariant part before applying saturation. An arbitrary truncation loses injectivity.
- **PROVED · Joining periodic ends (2026-12-28), worked.** The level rule applies even before the increasing union of stabilizers is known finitely generated. Joining $m$ simultaneous free factors adds $m-1$ to the sum of their reduced ranks, forcing termination for genuinely distinct contributions.
