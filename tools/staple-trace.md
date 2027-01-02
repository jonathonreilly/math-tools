---
name: Two sufficient staple coordinates for one Wilson trace
does: Replace a fixed exterior by two real numbers and bound the change of the conditional trace law in square-root distance.
use_when: Comparing two environments for an unrevealed link in a single SU(2) loop, including nearly parallel staples.
kind: comparison
field: Lattice gauge theory and probability
status: conditional
checked: CHECKED by hand, with selected ordered-ring implications in work/TraceLaw.lean. The application to a sequence of cuts is open.
source: Local derivation here for the wall test motivated by https://doi.org/10.5281/zenodo.25651325 pp. 7 and 9. The paper contains no such Wilson result.
found: 2026-12-26
---

## Statement

CHECKED local result. In periodic four-dimensional SU(2) Wilson theory with Haar probability, sides at least three and fixed \(\beta>0\), condition on all links except one \(U\). Regard the six oriented three-link detours \(q_i\) between its endpoints as unit quaternions. The link density is proportional to \(\exp(\beta U\cdot H)\) with \(H=\sum_iq_i\). Fix a unit exterior vector \(q\). For one incident plaquette take \(q=q_1\). Its normalized trace is \(T=U\cdot q\). The same formula covers a loop traversing this link once, with \(q\) the reverse of the remaining path, after matching orientations. Define
\[
 h=H\cdot q,\quad R=|H|,\quad z=\beta(R^2-h^2),\quad W=\beta(1-T).
\]
At fixed \(\beta\), two exteriors induce the same trace law **if and only if** they have the same pair \((h,z)\). For \(0<w<2\beta\) the normalized law \(K_{h,z}\) of \(W\) has density proportional to
\[
 \sqrt{g(w)}\, e^{-hw} A(zg(w)),\qquad
 g(w)=w(2-w/\beta),\qquad
 A(v)=\sum_{n\ge0}\frac{v^n}{(2n+1)!}.
\]

For two such pairs, along the straight segment in \((h,z)\) suppose \(R=\sqrt{h^2+z/\beta}\ge\rho>0\) and \(z\le L\). For instance it is enough that both endpoint values of \(h\) are at least \(\rho\) and both endpoint values of \(z\) at most \(L\). Then
\[
 \int(\sqrt{K_{h,z}}-\sqrt{K_{h',z'}})^2\,dw
 \ \le\ \min\left\{2,\ \frac14\left(\frac{3}{2\rho^2}+\frac L{\rho^3}\right)
        \left(|h-h'|+\frac{|z-z'|}{3}\right)^2\right\}.
\]
The coordinates and their differences still depend on the cutoff.

CHECKED full-link alternative. For two nonzero fields \(H=Re,H'=R'e'\) in the same link frame, with \(\theta=\arccos(e\cdot e')\), the squared distance between the square roots of the **full** link densities is at most
\[
 \min\{2,\ \tfrac38\log^2(R'/R)+\tfrac\beta4\max(R,R')\theta^2\}.
\]
Use two if a field vanishes.

## Why it works

CHECKED. Left and right multiplication on unit quaternions preserve the round metric, so uniform spherical measure is Haar. Given \(T=t\) under Haar, the transverse direction is uniform on the two-sphere. Integrating its cosine, uniform on \([-1,1]\), gives \(A(v)=\sinh(\sqrt v)/\sqrt v\), \(A(0)=1\). Multiply the marginal weight \(\sqrt{1-t^2}\) by the tilt and change variables. The ratio of the densities at \(t\) and \(-t\) recovers \(\exp(2\beta ht)\). After removing this tilt and the Haar factor, take the endpoint limit to fix the constant. Strict increase of \(A\) then identifies \(z\).

The log density derivative in direction \((a,b)\) is the centered version of
\[
 -aw+b G(w),\qquad G(w)=g(w) A'(zg(w))/A(zg(w)).
\]
On \(v\ge0\), \(A'/A\) is decreasing and at most \(1/6\). It is the mean of \(1/[2(2n+3)]\) under weights proportional to \(v^n/(2n+1)!\). Differentiating that mean in \(\log v\) gives its nonpositive covariance with \(n\). Also \(v A'/A\) is the mean of \(n\), whose derivative in \(\log v\) is its variance. Thus the derivative of \(u A'(zu)/A(zu)\) in \(u\) lies in \([0,1/6]\), including zero by continuity. Since \(|g'|\le2\), \(G\) is \(1/3\)-Lipschitz.

For the variance, put \(u=U\cdot H/R\), \(\lambda=\beta R\), \(s=\lambda(1-u)\). The density \(f\) of \(s\) is proportional to \(s^{1/2}e^{-s}\sqrt{2\lambda-s}\) on \((0,2\lambda)\). With \(p(s)=s/[2(2\lambda-s)]\),
\[
 (sf)'=(3/2-s-p(s))f .
\]
The boundary terms vanish and the endpoint singularity is integrable. Integrating against one and against \(s-Es\) gives \(Es+Ep=3/2\) and \(\mathrm{Var}(s)+\mathrm{Cov}(s,p)=Es\). Monotonicity of \(p\) gives \(\mathrm{Var}(s)\le3/2\). Integrating the derivative of \((1-u^2)^{3/2}e^{\lambda u}\) gives \(\lambda E(1-u^2)=3Eu\). Resolve \(q\) parallel and transverse to \(H\). The transverse component of a uniform two-sphere direction has variance \(1/3\), giving
\[
 \mathrm{Var}(W)=\frac{h^2}{R^4}\mathrm{Var}(s)+\frac{z}{R^3}Eu
 \le \frac{3}{2R^2}+\frac{z}{R^3}.
\]
An independent copy bounds the variance of a Lipschitz function by its squared Lipschitz constant times \(\mathrm{Var}(W)\). The squared \(L^2\) speed of the square root density is one quarter the score variance. Integrate along the segment. All differentiations for fixed positive \(\beta\) are on bounded support with analytic tilt and positive normalizer.

For a full link vary \(H=Re\) along a path. The radial and angular score terms are uncorrelated by transverse symmetry. The same two moments give score variance
\[
 \mathrm{Var}(s)(\dot R/R)^2 +\beta R (Eu)|\dot e|^2 .
\]
Interpolate \(\log R\) linearly and \(e\) along a constant-speed shortest great-circle arc. Integrating the square-root speed and squaring yields the alternative bound.

## Limits

CHECKED. If matching all six projections onto \(q\) sufficed, take \(q=1\) and the six detours \(1,1,1,1,i,i\) versus \(1,1,1,1,i,-i\). These are realizable by varying the distinct middle links, fixing the end links to identity. They also agree after projecting each detour to the adjoint group. Both have \(h=4\), yet \(z=4\beta\) and \(0\) give different laws. Rotating one transverse \(i\) towards \(j\) continuously varies their alignment at fixed individual real parts. Such independent transverse directions are absent on a circle.

The estimate alone supplies no tail bound on \(z\), no control of posterior transport and no count of the reveals needed. Small \(R\) or a segment crossing zero invalidates the speed bound. The density formula still holds. [Lean source](../work/2026-12-26/b22/TraceLaw.lean) and axiom report check the algebra after the two integration identities, penalty monotonicity, coefficient comparisons, the transverse polynomial bound, a domination inequality and the sample lengths. The analytic and geometric steps are hand checks.

## Tried on

- Yang–Mills (2026-12-26). CHECKED for one reveal using a link absent from the previous observations and the fixed start. Project each posterior exterior law onto \((h,z)\) before using [the residual comparison](residual-wall.md). For residual mass \(d\) and a coupling of its signed parts, let \(B\) be the displayed bound for each paired kernel, using 2 off the good region. Joint concavity of affinity gives squared distance between square roots at most \(d E B\) by coupling the common mass identically. If each paired density sum is at most \(k\) times the output density sum pointwise, rationalization gives the alternative \(2d^2 E[kB]\). Indeed \((\sqrt a+\sqrt b)^2\le2(a+b)\). Use the cheaper estimate at the level of the whole conditional comparison. ARGUED, open for a full slice. Test whether the posterior transport of these two coordinates gives a summable cost as the mesh shrinks. A fixed error per link kills this estimate. An earlier observation depending on the same link generally changes its conditional law.

- Full Wilson slice (2026-12-26). CHECKED as a conditional reduction. Use tree links first, scalar projection on the first cycle and full fields on subsequent links. [The reveal order](../work/2026-12-26/b22/transfer.md#an-order-that-reveals-a-full-wilson-slice) is complete. ARGUED, open. Test the angular term first. If its expected clipped transport stays of order one on a positive density of links, this sufficient test fails.
