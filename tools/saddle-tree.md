---
name: A spanning tree gives a convex corner at a saddle exchange
does: Turn changing connectivity of sublevel sets into a maximum of smooth functions with a signed singular Hessian.
use_when: One needs to differentiate a sum of selected critical values through ties.
kind: comparison
field: Geometric rigidity
status: proved
checked: CHECKED the component integral, the uniform perturbation estimate and the sign by smoothing. Focal singularities not audited.
source: https://hexagonmath.org/2612.08108v2 §6, minimal spanning trees and convex corners, then §§6–7 for focal values and rigidity
found: 2026-12-26
---

## Statement

PROVED. On a closed two-sphere let $\theta$ be smooth Morse, $b(t)$ the number of components of $\{\theta<t\}$, and take $u<\min\theta$, $v>\max\theta$. Set $\Phi(\theta)=v-\int_u^v b(t)\,dt$. For a smooth parameter family of Morse functions there is locally a fixed connected multigraph on the minima with saddle edges, and
$$\Phi=\max_{\text{spanning trees }T}\left(\sum_i m_i-\sum_{e\in T}s_e\right)$$
for minimum values $m_i$ and saddle values $s_e$. For distinct saddle levels exactly the component-merging saddles are subtracted. Two Morse functions with at most $N$ minima each have $|\Delta\Phi|\le 2N\|\Delta\theta\|_\infty$.

CHECKED corollary. On a Euclidean parameter patch let $P$ be a smooth positive semidefinite symmetric matrix field with divergence zero. If the active branch $f_T$ is unique a.e., then $\operatorname{div}(P\nabla\Phi)\ge P:D^2 f_{T(\cdot)}$ distributionally, with the right side evaluated a.e.

## Why it works

PROVED. Fix the critical points by the parametric Morse lemma and use one gradient-like field without saddle connections locally (CITED Morse theory). Join the minima reached by descent on the two sides of each saddle. Crossing a basin boundary traces precisely such an edge. At any level, Kruskal's forest has the same components as the sublevel set.

CHECKED. Integrate the number of vertices present minus accepted edges present. The coefficient of $v$ is one. Minimizing edge cost gives a maximum after subtraction. For sup error $\epsilon$, components at $t+2\epsilon$ that meet the old sublevel at $t$ inject into components of the perturbed sublevel at $t+\epsilon$ by choosing one each. All others require minima in $[t,t+2\epsilon)$. Integrate, allowing the end shift, and reverse. For the sign, replace the maximum by $\tau\log\sum_T e^{f_T/\tau}$. Its Hessian adds a positive covariance divided by $\tau$ to the weighted Hessians. Test against a nonnegative function and let $\tau\downarrow0$.

## Limits

PROVED in the specific geometry. Births and deaths require another argument. Near a fold, the paper perturbs the cubic normal form with a linear term of order the parameter displacement $s$ on radius $r$. An $O(Nrs)$ error permits division by $s$ before shrinking $r$. The tree formula alone gives no fold estimate or uniform bound on $N$.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED, no direct use. Even an action landscape on a gauge slice needs control of degenerate critical sets and of the number of minima with volume. A critical-value sum also lacks the fluctuation weights in the partition function.
- Higher-dimensional marked length spectrum rigidity (2026-12-26) · ARGUED, open. Test the sign of the curvature contraction on a single normal front with three focal directions before extending the tree argument. Component counts see only the joining saddles.
