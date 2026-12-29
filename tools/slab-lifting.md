---
name: Gaussian modes from transverse ridges and escaping centers
does: Turn N certified slab peaks into at least N plus k strict modes of k planar Gaussians.
use_when: Near-flat directions allow component centers to escape while the compact landscape persists.
kind: construction
field: Gaussian mixture geometry
status: proved
checked: Codex checked the compact limit, moving curvature margins and distant-line argument by hand.
source: https://doi.org/10.5281/zenodo.25646920 §§3.2–3.5 and 5, pp. 6–10 and 12–13, Theorem 1.2 and Lemma 5.1
found: 2026-12-26
---

## Statement

PROVED. Let \(n_i\) be pairwise nonparallel unit normals in the plane, \(1\le i\le k,\ k\ge1\), with real offsets \(d_i\). Suppose \(F(x)=\sum_i e^{-(n_i\cdot x-d_i)^2/2}\) has \(N\) disjoint closed positive-radius discs, each with Hessian \(\preceq-cI,\ c>0\), and center value strictly above its whole boundary. Then an equal-weight mixture of \(k\) Gaussians has at least \(N+k\) nondegenerate modes. Before lifting, a new nonparallel line sufficiently far out adds at least \(k\) more certified discs.

## Why it works

CHECKED. Choose unit tangents \(t_i\), means \(d_i n_i+\sigma t_i\), variances \(1,\sigma^2\) along normal and tangent. Strip off the common normalizer. On fixed compact sets the functions converge in \(C^2\) to \(e^{-1/2}F\). At each moving mean on radius \(1/(16\sigma)\) the own component has negative Hessian of magnitude at least \(1/(2\sigma^2)\) in every direction, hence boundary drop at least \(1/(1024\sigma^4)\). Other normal residuals have size at least \(c'\sigma\), so polynomial times Gaussian errors are smaller than both margins.

For the extra line \(v\cdot x=T\), each old intersection moves with velocity \(a_i\) given by \(v\cdot a_i=1,n_i\cdot a_i=0\). These velocities differ. In each moving chart only two ridges survive, with Hessian \(-vv^t-n_i n_i^t\) at zero.

## Limits

Angles must be fixed before sending \(\sigma\) to infinity. The paper first perturbs parallel families into fans. No full numerical disc table, fan inequalities or author kernel certificates checked.

## Tried on

- Yang–Mills (2026-12-26) ARGUED. No direct use. Narrow wells on a noncompact plane give no gauge-invariant transfer estimate.
- Maximum number of Gaussian mixture modes (2026-12-26) ARGUED, open. Optimize slab arrangements first. Reject a candidate disc if its center gradient exceeds the proposed Taylor margin unless the boundary is checked separately.
