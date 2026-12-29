---
name: Resolving modulation by shifting a narrow Gaussian
does: Bound triangular frequency blocks uniformly in their modulation by refining only the active Gaussian row.
use_when: Modulated kernels have a square budget over frequencies and scales at each output but their supremum sums diverge.
kind: bound
field: Harmonic analysis
status: proved
checked: CHECKED by Codex, phase compensation, refined heat coefficient and bivariate covariance
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Annular-variation-of-the-triangular-Hilbert-transform-at-the-symmetric-point-October-5-2026/annular-variation.pdf §6 and §3 on joint convexity
found: 2026-12-26
---

## Statement

**PROVED** For \(\Lambda_K\) defined in [mask-switches](mask-switches.md) let \(G_v\in L^3(\mathbb R^2)\), \(q>0,D\ge1,\ \Xi\subset[-2D,2D]\) measurable, \(d\gamma=d\xi/D\), \(I\subset\mathbb Z\) finite. Define
\[
 \ell_\xi(z)=D^{-1}(g_q(z)e^{i\xi z})',\quad H_\xi=\ell_\xi^{*3},\quad
 \mathcal D_L f(t)=L^{-1} f(t/L).
\]
Take coefficients \(\mu_{a,b,k}(\xi)\) measurable in frequency and constant on a common finite rectangular partition of \((a,b)\), with \(|\mu|\le C_1\) almost everywhere and \(\sum_{k\in I}\int_\Xi|\mu_{a,b,k}|^2d\gamma\le C_1^2\) at every output. For
\(K_{a,b}=\int_\Xi\sum_k\mu_{a,b,k}(\xi)\mathcal D_{2^k}H_\xi\,d\gamma\)
one has \(|\Lambda_K|\le C(q,C_1)\prod_v\|G_v\|_3\), independently of \(D\) and \(I\).

## Why it works

**CHECKED** For \(L=2^k,\ a_0=qL^2,\ \omega=\xi/L\) use disjoint slabs \(2a_0<s<3a_0\). Set \(\theta=1/(16D^2), b'=\theta s\). Conditional on the sum \(u\) of independent Gaussians of variances \(b',a_0-b'\), the second summand has mean \((1-b'/a_0)u\) and variance \(b'(1-b'/a_0)\). Its characteristic function gives
\[
 g_{a_0}(u)e^{i\omega u}
 =e^{\omega^2a_0b'/(2(a_0-b'))}
 \int g_{b'}(u-d)e^{i\omega a_0 d/(a_0-b')}g_{a_0-b'}(d)\,dd .
\]
The prefactor stays bounded. Differentiate and multiply by \(L/D\). Relative to shifts of law \(g_{s-b'}\), the score coefficient is \(O_q(\sqrt{\theta s})\). Joint convexity of the [Gram Hessian](triangle-hessian.md) gains \(\theta s\) on the squared cost.

**PROVED** Average the [plane heat identities](star-heat.md) over these shifts. The moving plane variance adds \(1-\theta\) to \(2+\theta\), leaving \(\theta\widetilde V_v\le-2\partial_s\widetilde J_v+\tfrac12\sum_{w\ne v}\widetilde Y_{vw}\), with tildes denoting shift averages. Pay column costs by heat flows keeping just one edge, for which the mixed derivative vanishes. At a slab boundary the changing edge enters at least quadratically. The two-coordinate covariance \(s\left(\begin{smallmatrix}2\theta&-\theta\\-\theta&3\end{smallmatrix}\right)\) has determinant \(s^2\theta(6-\theta)\) and is dominated by \(4s\,\mathrm{diag}(\theta,1)\). Two line maximal averages therefore control the boundary term uniformly. The square budget pays the mixed terms and, with the supremum bound, the cubes.

## Limits

**ARGUED** On a grid require \(h^2\le q\min_{k\in I}2^{2k}/(16D^2)\) for nonempty \(I\). A fixed mesh cannot resolve unlimited modulation. I did not audit the continuum approximation or every slab-boundary integral.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · Untested for a local heat-kernel expansion only. Test if modulated SU(2) kernels admit a similarly bounded coefficient after a variance reduction of order inverse Casimir. A dimension factor growing with spin or a remainder growing with the cutoff kills this application.
