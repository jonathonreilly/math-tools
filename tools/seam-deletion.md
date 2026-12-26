---
name: Paying a negative seam term by deleting level sets
does: Control a possibly negative boundary curvature by an interior gradient form and the pressure error.
use_when: A minimizing phase is retained on one side of a cut and tests need not vanish on its boundary.
kind: bound
field: Weighted geometric measure theory
status: proved
checked: CHECKED by Codex via coarea and the Young inequality margin for both signs.
source: [Wall convention and deletion](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positive-scalar-curvature-and-uniform-codimension-two-width-September-23-2026/build/appendices/minimizers.tex#L946-L1084)
found: 2026-12-22
---

## Statement

PROVED · In a smooth weighted manifold with density $\omega>0$ take a locally minimizing phase $\Omega$ for weighted perimeter minus weighted volume with smooth pressure $p$ under compact variations. On its regular wall $S$, weighted outward mean curvature is $p$. Suppose $2|\nabla p|\le0.67p^2+1.02\Pi$, $\Pi\ge0$. For real smooth compact tests on the closed side avoiding singularities,
$$
3.05\int_\Omega|\nabla v|^2+2\int_S pv^2\ge-1.02\int_\Omega\Pi v^2,
$$
with weight in all integrals. Complementing the phase reverses $p$.

## Why it works

Delete the part where a nonnegative test $f$ exceeds a level. Integrate the perimeter comparison in the level to obtain $\int_S f\le\int_\Omega(|\nabla f|+pf)$. Use $f=2(-p)_+v^2$. The pressure term now supplies $-2p^2v^2$ on the adverse region. Bound the mixed derivative by $3.05|\nabla v|^2+(4/3.05)p^2v^2$. The margin $2-4/3.05-0.67=113/6100$ is positive.

## Limits

Local stability alone does not authorize deletion. More generally the same proof for $2|\nabla p|\le a p^2+B$ needs gradient coefficient $b$ with $4/b+a\le2$. It uses no zero trace.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED No direct use seen. A free energy of a sum over interfaces has no minimality under deletion of a prescribed level set.
