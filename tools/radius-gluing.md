---
name: Gluing bounded potentials by comparable radii
does: Smooth a bounded positive potential with arbitrarily small curvature loss by controlling overlap errors.
use_when: The local potentials may be discontinuous, but chart changes distort small balls by a bounded factor.
kind: local-to-global
field: Pluripotential theory
status: proved
checked: Codex checked the logarithmic bound, overlap estimate and inactive-branch margin.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Canonical-ampleness-of-compact-hyperbolic-Kahler-manifolds-September-23-2026/canonical-ampleness.pdf §6 smoothing lemma and Appendix A
found: 2026-12-26
---

## Statement

**PROVED.** On a compact complex manifold with smooth Hermitian metric $k$, let $\alpha$ be a smooth closed real $(1,1)$-form. If $u$ is bounded real with $\alpha+i\partial\bar\partial u\ge0$ in distributions, then for every $\epsilon>0$ a smooth real $u_\epsilon$ exists with $\alpha+i\partial\bar\partial u_\epsilon\ge-\epsilon k$. The paper uses a Kähler background. The comparison used on each chart is uniform over all centres with closed radius-$R$ balls in the domain on which the plurisubharmonic $\psi$ satisfies $m\le\psi\le M$. For $S_x(r)=\sup_{\bar B(x,r)}\psi$, $A>1$ and $0<Ar<R$,
\[
 0\le S_x(Ar)-S_x(r)\le (M-m)\frac{\log A}{\log(R/r)}.
\]

## Why it works

**CHECKED.** The annulus maximum principle on each complex line makes $S_x$ convex in log radius. Interpolate between $r$ and $R$. For $\alpha=i\partial\bar\partial a_i$ take the plurisubharmonic representative $\psi_i=a_i+u$. The sliding supremum at radius $b$ is upper semicontinuous by compactness of the translation ball and plurisubharmonic by submean. Smooth it with a probability kernel supported at radius $b/4$. Inclusion of balls sandwiches the result between suprema at $b/2$ and $2b$. On smaller overlapping charts the radii change by fixed factors and $a_i-a_j$ varies by $O(b)$. After subtracting $a_i$, discrepancies are $O(1/|\log b|)+O(b)$.

Choose discrepancies below $\sigma$. Add $\sigma\chi_i$ with smooth cutoffs zero on a smaller cover and $-3$ near chart edges, $i\partial\bar\partial\chi_i\ge-Ck$. Smooth the maximum by independent shifts of size $<\sigma/4$. Boundary branches lag by $>2\sigma$, so deleting them has no effect. Translation equivariance and convexity preserve the lower bound $-C\sigma k$.

## Limits

No uniform approximation to $u$ follows. A large oscillation or chart distortion may require exponentially small $b$. The Hermitian version is **ARGUED** from the same proof since only a fixed lower bound for cutoff Hessians is used. I did not reprove the distributional representative theorem.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, untested.** For a bounded plurisubharmonic remainder after bulk subtraction, compare different local regularization radii. First check the sign of the complex Hessian of the subtracted quantity. A difference of log norms need not retain it, and an extensive oscillation defeats the estimate.
