---
name: Tangential determinant repair with a fixed flux
does: Convert a weighted elliptic eigenpair into a metric eigenpair by modifying conductivity only along regular level sets.
use_when: A cutoff has left a determinant mismatch in a collar where the gradient is nonzero.
kind: construction
field: Spectral geometry
status: proved
checked: Codex derived the general-dimensional scalar formula and checked volume, flux and smooth extension.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Smooth-counterexamples-to-Yaus-nodal-upper-bound-in-dimensions-three-and-four-September-23-2026/paper.pdf §4, annular repair and §9, determinant repair on the collar
found: 2026-12-22
---

## Statement

**PROVED** in dimensions three and four. **CHECKED** in this general form. Let $(M,h)$ be smooth of dimension $d\ge2$ and $q,\rho>0$ smooth. Suppose real smooth $t$ solves
$\operatorname{div}_h(q\nabla_h t)=-\Lambda\rho t$.
Assume the support of $\rho^{d-2}-q^d$ is compactly contained in an open set $U$ with $dt\ne0$. In $U$ let $\Pi$ be $h$-orthogonal projection onto $\ker dt$. Set
\[
 c=(\rho^{d-2}/q^d)^{1/(d-1)},\qquad
 A=q(I+(c-1)\Pi),\qquad g^{-1}= \rho^{-1}A h^{-1},
\]
extending $(c-1)\Pi$ by zero. Then $g$ is a smooth metric with volume $\rho\,dV_h$, $-\Delta_g t=\Lambda t$ and $g=(\rho/q)h$ off the defect support. In particular the exterior is unchanged wherever $q=\rho=1$.

## Why it works

**CHECKED.** One eigenvalue of $A$ is $q$, the others $qc$. Thus $\det A=q^dc^{d-1}=\rho^{d-2}$ and $\det(g^{-1}h)=\rho^{-2}$. Also $A\nabla_h t=q\nabla_h t$, so changing the volume cancels the inverse-metric prefactor in divergence. The projection is smooth on $U$ and multiplied by zero on a neighborhood of its boundary.

**PROVED.** In four dimensions after localizing a [conformal correction](conformal-eigenpair.md) to $\widehat Z$, use $t=v/\widehat Z$, $q=\widehat Z^2$ and $\rho=\widehat Z^2(1-V/\Lambda)+\widehat Z\Delta_{h_1}\widehat Z/\Lambda$ with base $h_1$. Only the transition collar needs repair. To differentiate the projection divide $dt$ by a known nonzero amplitude before normalizing. If the resulting covector is bounded below and its order-$j$ derivatives are $O(k^j)$, the projection obeys the same derivative bounds. This removes the exponential amplitude loss.

## Limits

**ARGUED.** The formula is singular at critical points of $t$ within the defect. It preserves the flux for one wave. Prescribing several waves may exhaust the tangential directions.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct use.** Preserving one flux leaves all other spectral sectors free. A comparison proof on the full transfer space cannot assume that such a change preserves its trace.
