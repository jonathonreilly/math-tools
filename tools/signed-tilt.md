---
name: One-sided cancellation of projected mass by tilt
does: Control a signed projected excess by an error smaller than every inverse power of the log of inverse excess.
use_when: A nearly planar stationary object can change sheet count and absolute tilt bounds lose a leading term.
kind: bound
field: Geometric measure theory
status: proved
checked: Codex checked normalization and the cancellation on tilted planes. The multilevel barrier and induction were not independently proved.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Almost-everywhere-regularity-of-stationary-integral-varifolds-September-23-2026/paper.pdf §§2–6, flat case of signed excess and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Codimension-One-Bound-for-the-Singular-Set-of-a-Stationary-Integral-Varifold-October-5-2026/varifold-singular-dimension.pdf §§3 and 6, use at the height scale
found: 2026-12-22
---

## Statement

**PROVED** in the earlier manuscript and **CITED** by the later one. In Euclidean $\mathbb R^m\times\mathbb R^n$, $m,n\ge1$, take a stationary integral $m$-varifold of weight $\mu$ restricted to an interior cylinder over $B_4^m$ with room for interior tests. Require the support over compact base subsets to stay in a bounded vertical region separated from the artificial vertical boundary, so base tests can be cut off vertically with no extra first variation. Use units in which base radius is one, dividing mass by the physical radius to power $m$. Write $\pi$ for horizontal projection, $P$ for tangent projection, $e=\mathrm{tr}\,P_{vv}$. For any integer $Q\ge1$ put
\[
 M=\pi_*\mu-Q\,dy,\quad D=\pi_*(e\mu),\quad
 F_Q(T)=\exp^{\circ 2Q}\!\sqrt{\log^{\circ 2Q}T}.
\]
If $(|M|+D)(B_4)\le d=e^{-T}$ for $T$ sufficiently large depending on the fixed dimensions and $Q$, then every $1$-Lipschitz $0\le w\le1$ supported in $B_1$ satisfies
\[
 \int w\,d(2M-D)\le d\,e^{-F_Q(T)}.
\]
No a priori multiplicity cap is imposed. In particular for sequences with $|M|+D=O(a^2)$ there, $a\downarrow0$, local weak limits of $a^{-2}(M,D)$ satisfy $2M_\infty\le D_\infty$ in $B_1$.

## Why it works

**PROVED.** Subtract a small positive margin from the signed test. Hypothetical positive mass yields [heat contacts](heat-contact.md). A power-weighted supremum of future accumulated mass controls unsigned Gaussian averages. Compare squared distances to $Q$ height centers. Separated clusters permit smaller-count estimates on stationary restrictions. Merging centers can interrupt at most $Q-1$ of $Q$ disjoint level ranges. In the uninterrupted range a height moment leaves a definite fraction with controlled density. Repeated flux witnesses then contradict [packing with reversals](density-retracing.md). This is where integrality enters.

**CHECKED.** For a single plane of slope $t$ in one direction, put $u=\sqrt{1+t^2}$. The projected mass density is $u$, the tilt density $u-u^{-1}$, and the signed residual at $Q=1$ is $(u-1)^2/u$. Thus the quadratic term cancels but exact nonpositivity at finite scale is false. The limit follows by choosing $d=Ca^2$ and rescaling each nonnegative smooth test to satisfy both bounds.

## Limits

**ARGUED.** The gain is faster than any $T^{-p}$ and slower than $e^{-\epsilon T}$ for fixed $\epsilon>0$. There is no power gain in $d$ here. Curved reference surfaces require additional curvature and offset terms and scale smallness. Moving the comparison plane to a smooth fitted graph without those terms is unjustified.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct use.** A quadratic cancellation alone survives for a Gaussian field. The finite integer splitting and the stationary restrictions used to obtain the uniform error have no identified counterpart for Wilson plaquette fluctuations.
