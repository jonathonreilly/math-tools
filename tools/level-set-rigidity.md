---
name: Strictness from stationary level sets
does: Force constant coupled amplitudes when a square certificate degenerates on a level of each amplitude.
use_when: A tensor bound becomes semidefinite on the boundary and a rational majorant touches its target only at one value.
kind: rigidity
field: Einstein geometry
status: proved
checked: Codex checked the scalar rigidity deduction including zero sets. The coefficient signs were checked separately in Lean. The geometric reduction remains a paper result.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Zero-Plane-Rigidity-for-Einstein-Four-Manifolds-October-4-2026/einstein-boundary.pdf §6 and §7, constancy of Weyl norms, Appendix A and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positively-curved-Einstein-four-manifolds-September-23-2026/paper.pdf §6 and §8, half-conformal flatness
found: 2026-12-22
---

## Statement

**PROVED** as the last scalar step in the coupling argument. On a connected closed Riemannian manifold let $v,b\ge0$ be Lipschitz, $p=dv,q=db$, and put
\[
 R(u)=4(1+u)/(1+6u+u^2),\quad r=R(v)|p|^2+R(b)|q|^2,\quad
 j=(|p|^2+|q|^2)(|p|^2/v+|q|^2/b).
\]
Read $0/0$ as zero. Suppose $j$ integrable and there are measurable finite $\Theta,c$ with $c\ge1/10$ and an integrable $I$ such that
$\int I\ge0$ and $I\le-cj+2\Theta r-\Theta^2/c$ almost everywhere. Then both amplitudes are constant. No sign assumption on $\Theta$ is needed.

## Why it works

**CHECKED.** The denominator of $R$ minus $4\sqrt u(1+u)$ equals $(\sqrt u-1)^4$. Hence $R(u)\le1/\sqrt u$ for positive $u$. For a Lipschitz function its gradient vanishes almost everywhere on each fixed level set by differentiation at density points. Exclude the null exceptions on levels zero and one for both amplitudes. Wherever any gradient is active,
\[
 r< |p|^2/\sqrt v+|q|^2/\sqrt b\le\sqrt j .
\]
The bound becomes $-(\Theta-cr)^2/c-c(j-r^2)$, strictly negative there. Nonnegative integral eliminates all active gradients.

**PROVED.** The manuscripts obtain the premise by balancing global moments, using weighted Hessian and norm equations and bounding the quartic, quadratic and constant pieces separately. For normalized Weyl norms $v,b$, nonzero blocks have $\mathbb E v^2,\mathbb E b^2\ge1$. Under $v+b\le2$ both constants must then equal one. Strict curvature excludes this case. On the boundary the norm equations force parallel blocks.

## Limits

**CHECKED.** The equality argument supplies no uniform coercivity near one. The quartic contact permits very small deficits. A continuum of touching values would defeat the fixed-level argument.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct estimate.** This could exclude an exact limiting extremizer only with compactness and a proved signed integral identity. Oscillation about a touching value tests and defeats a proposed uniform quadratic remainder from this scalar argument alone.
