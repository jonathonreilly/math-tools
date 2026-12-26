---
name: Quadratic small-curvature tail by counting minima
does: Bound the chance of a nearly degenerate minimum without paying for a spatial net.
use_when: Conditional on the gradient, the Hessian contains an independent scalar shift of bounded density.
kind: concentration
field: Random real algebraic geometry
status: proved
checked: CHECKED the determinant gain and radial normalization by hand.
source: https://arxiv.org/pdf/2612.39852v1 §5.1 Lemma 5.1, (26)–(28), Proposition 5.2
found: 2026-12-26
---

## Statement

PROVED. Let $n\ge3,d\ge2$ and $F(x)=\sum_{|\alpha|=d}\sqrt{\binom d\alpha}\,g_\alpha x^\alpha$ on $\mathbb R^{n+1}$ with independent standard real Gaussians. Let $b(F)$ be the least eigenvalue of the intrinsic Hessian, minimized over all local minima on the unit sphere. For $0<u<1$,
$$\Pr(b(F)\le u)\le C_{n,d}u^2,\qquad
\Pr(b(F)\le u\|F\|_{\rm BW})\le C'_{n,d}u^2,$$
where $\|F\|_{\rm BW}^2=\sum g_\alpha^2$.

## Why it works

CITED Kac–Rice and almost sure Morse nondegeneracy. Count critical points with smallest eigenvalue in $(0,u)$ and bound the probability by the expected count. The density of gradient zero is $(2\pi d)^{-n/2}$. At a pole, linear monomials give the gradient, quadratic tangent terms the Hessian matrix $A$ before curvature correction, and the pure axial coefficient gives an independent shift $-d g I$. By isotropy one point suffices.

CHECKED. Condition on $A$. For any one eigenvalue of $A$, the shift putting it in $(0,u)$ restricts $g$ to an interval of length $u/d$. On that interval the Kac–Rice determinant is at most $u(2\|A\|+1)^{n-1}$. Sum over $n$ choices and use Gaussian moments. Take a decreasing limit for the closed threshold. The normalized event is radial-independent, so intersecting it with $\|F\|_{\rm BW}\le1$ costs only a fixed probability.

## Limits

The determinant supplies a second power which is unavailable at an arbitrary sampled point. Constants are dimension dependent. The deterministic conversion to SOS degree in Appendix A and its formal dependencies were not checked.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED. Try only after removing gauge zero modes and deriving a conditional shift law on a block of bounded physical size. A deterministic symmetry zero eigenvalue or a shift density growing with the cutoff kills this version. Wilson fluctuations have no supplied Kostlan law.
