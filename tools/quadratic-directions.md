---
name: Testing curvature by quadratic sublevels
does: Turn a family of almost tangent line tests into a quantitative affine plate estimate.
use_when: A ruled surface passes directional spanning tests and the condition number of the defining polynomial is uncontrolled.
kind: rigidity
field: Incidence geometry
status: proved
checked: CHECKED by Codex by restricting a homogeneous quadratic to time one and integrating along paths
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Endpoint-pointwise-convergence-for-the-Schrodinger-equation-in-higher-dimensions-September-24-2026/paper.pdf §7 angular induction, line tests and affine plate covering
found: 2026-12-22
---

## Statement

**PROVED** (local argument in tangent coordinates). Let a $C^2$ graph $z=\phi(y,t)$ have a base region in $\mathbb R^{d-1}\times\mathbb R$, $d\ge2$. At each point of a subset $S$, suppose a set $V$ of velocities obeys $|D^2\phi[(v,1),(v,1)]|\le\epsilon$ for every $v\in V$. Assume for every polynomial $P$ of degree at most two with Euclidean monomial coefficient norm one there is $v\in V$ with $|P(v)|>\eta>0$. Then $\|D^2\phi\|_{\rm op}\le\epsilon/\eta$ there. If every point of $S$ is reachable from one base point in $S$ by piecewise smooth paths inside $S$ of length at most $D$, the graph over $S$ differs vertically from the starting tangent plane by at most $\epsilon D^2/(2\eta)$.

## Why it works

**CHECKED** In block coordinates the test polynomial is $v^TCv+2b\cdot v+a$. Its coefficient norm dominates the Frobenius norm of the full symmetric Hessian, since mixed entries are doubled. Normalize and use the excluded sublevel. Along an arclength path the gradient difference at length $s$ is at most $s\epsilon/\eta$. Integrate once more. In the paper the directions must first be moved onto the exact tangent hyperplane with bounded distortion.

**PROVED** To reduce a quadratic sublevel $|P|\le R^{-4}$ to thin affine strips, dyadically sort $|\nabla P|\sim m$ down to $R^{-1}$. Small gradients force localization by a nontrivial linear component of the gradient. At inverse width $s\gtrsim K/m$, Taylor gives strip width $O(m^{-1}(s^{-2}+R^{-4})+R^{-1})$ for $s\le R/K$. The gap from $s\lesssim1/(Km)$ involves only boundedly many factor-$K$ refinements.

## Limits

**CHECKED** The graph $\phi(y,t)=y^2-t^2$ has two independent time-one null directions $(1,1),(-1,1)$ of its Hessian, so linear spanning alone fails. Stay within the small-Hessian set when connecting points. I did not verify uniform semialgebraic complexity or decoupling losses.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), no direct use. Data confined to commuting color directions could lie on a quadratic zero set and miss mixed response.
- **ARGUED** Higher-dimensional restriction at the endpoint (2026-12-22), test whether significant directions avoid all normalized quadratic sublevels after partitioning. Ruled quadrics are the first obstruction.
