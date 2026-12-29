---
name: Local Gram cuts on threshold chains
does: Exclude low-rank positive semidefinite points in an affine cube even with exceptional bad vertices.
use_when: A concave sum of low eigenvalues is positive at almost every vertex and global linear corrections fail.
kind: rigidity
field: Spherical codes
status: proved
checked: CHECKED by Codex by the layer-cake identity and the sign of the PSD correction
source: https://doi.org/10.5281/zenodo.25649438 §5.1–5.3 pp. 7–9
found: 2026-12-26
---

## Statement

PROVED in the paper's Gram cube. Let \(G:[0,1]^m\to\operatorname{Sym}_n\) be affine, \(1\le k<n\), \(f(G)=\sum_{i=1}^k\lambda_i^\uparrow(G)\), \(G_S=G(1_S)\). For every S with \(f(G_S)\le0\) suppose there is a positive semidefinite \(Q_S\) such that
\[
 f(G_T)-\operatorname{tr}(Q_SG_T)>0
 \quad\text{whenever } T\subseteq S \text{ or } S\subseteq T.
\]
Then no G in the cube is positive semidefinite of rank at most \(n-k\). For a boundary version one can leave vertices with f=0 untreated if the cuts for negative vertices are nonnegative on comparable sets and strict at their own vertex. Every feasible point is then a mixture along a chain of zero vertices.

## Why it works

CHECKED. Write \(G(x)=\int_0^1G_{\{i:x_i\ge t\}}dt\). The bottom eigenvalue sum is the minimum of traces against rank-k orthogonal projections, hence concave. A feasible matrix has f=0, so some positively weighted threshold must have nonpositive f. All other thresholds are comparable with this one. The corrected concave function is positive on their mixture but cannot be positive at a feasible point. In the boundary version any negative vertex carrying positive weight would still give a contradiction. If the remaining zeros are PSD, ranks of mixtures are dimensions of sums of ranges.

## Limits

The cuts depend on the exceptional vertex. Try \(Q_S=\kappa ww^T\) with w killing neighboring feasible roots and negative on the bad matrix in the sense \(w^TG_Sw<0\). The paper's graph classifications and finite signs are CITED.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no immediate use. Wilson moment feasibility does not impose a small exact rank.
- Five-dimensional kissing problem (2026-12-26) — ARGUED, untested for larger contact submatrices. Test whether the neighboring roots have any common null direction with negative quadratic form on the exception.
