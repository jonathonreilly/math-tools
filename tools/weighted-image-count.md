---
name: Weighted image counting at a sharp constant
does: Excludes a saturated comparison if separate bounded-cost changes create a strict vanishing loss with bounded weighted overlap.
use_when: Many possible perturbations exist but their selected locations are biased and their supports overlap.
kind: rigidity
field: Random metrics and change of measure
status: proved
checked: CHECKED here by integrating the output multiplicity and testing the need to exclude the equality atom.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Canonical-conformal-limits-of-subcritical-FK-planar-maps-September-24-2026/main.pdf — §10, transfer domination, strict loss and weighted image count in the metric comparison
found: 2026-12-22
---

## Statement

**PROVED** (§10, measure-theoretic core). Fix a probability $P$, measurable extended-real observable $R$, finite constant $C$ and $\epsilon_N\downarrow0$. For each $N$ take finitely many nonnegative deterministic weights $w_i$, source submeasures $\mu_i$ and their mass-preserving images $\nu_i$ under possibly randomized maps. Suppose each $\nu_i\le KP$, supported on $G_i\cap\{0<C-R\le\epsilon_N\}$, with $G_i$ measurable in the output alone. If
$$\sum_i w_i1_{G_i}\le B_N\quad P\text{-a.s.},\qquad 0<B_N<\infty,$$
then $\sum_i w_i\mu_i(1)=o(B_N)$ for fixed $K<\infty$. More precisely the ratio is at most $KP(0<C-R\le\epsilon_N)$. Thus a lower bound $c B_N$ along a subsequence rules out the source scenario.

## Why it works

**CHECKED.** Bound each image on its own support and sum inside the common integral. The strict one-sided windows decrease to the empty set even if $P(R=C)>0$. Restricting a dominated *unselected* image to a source event only decreases mass. Renormalizing by that event's probability would destroy this argument.

**PROVED** in the application the source weights measure the amount of geodesic that one hole can cover. Integrating multiplicity over a fixed positive length gives order $N$ over $N$ scales. The changed geodesic must cross a prescribed slab for length at least a fixed multiple of that weight. Bounded spatial overlap at one scale, bounded label multiplicity and a total length cutoff give $B_N=O(N)$. Cutting at first and last encounters with a shrinking perturbation controls the reverse error regardless of repeated visits. The observable uses one fixed fraction of the anchor path under the common output law.

## Limits

For $R=C$ a.s., replacing the strict condition by a closed window allows the identity with one weight one. A varying $R_N$ can also concentrate at $C-1/N$. The proof of the local shortcut and the required uniform field density cutoffs is not independently checked. There is no automatic strict gain from a change of measure.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Try to perturb one of many blocks along a witness for an almost conserved gauge-invariant mode. First require an output-only witness and a uniform likelihood cutoff. A fixed action increase $c>0$ over a change costs a factor of order $e^{\beta c}$ in inverse density for a volume-preserving move. If that cost persists, or the functional changes with cutoff without a common limiting law, the argument stops. No such move has been established.
- **ARGUED · First-passage percolation fluctuation exponents (2026-12-22), untested.** A near-extremal ratio must be measurable from the perturbed environment alone. Test the multiplicity bound on geodesics with many returns.
