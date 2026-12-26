---
name: Variance from a nonlinear Fenchel deficit
does: Controls the oscillation of a transformed difference of convex potentials by a one-sided duality error.
use_when: Quadratic control fails on large excursions but a subquadratic loss is available.
kind: rigidity
field: Geometric flows and optimal transport
status: proved
checked: CHECKED by Codex for the sign, the cofactor comparison and the endpoint conversion
source: https://arxiv.org/pdf/2612.41264#page=25 (§4, (4.16) and Lemma 4.3, pp. 22 and 25–26)
found: 2026-12-26
---

## Statement

**PROVED.** On a bounded open convex domain $\Omega\subset\mathbb R^m$ let $u,v$ be bounded convex functions. Use conjugates over $\Omega$, $\ell=v^*-u^*$ and $M=1+\operatorname{osc}u+\operatorname{osc}v$. For $1<p<2$, $L\ge1$ put
$$\psi(t)=t(1+t^2/L^2)^{(p-2)/2},\quad \Phi(t)=\int_0^t\psi,\quad U(t)=\operatorname{sgn}(t)\sqrt{2\Phi(t)}.$$
Then
$$\inf_a\int_\Omega |U(u-v)-a|^2\le C_{m,p}M\int_\Omega [\psi(\ell(\nabla u))-\psi(u-v)].$$
Lebesgue measure is used on both sides. The proof of this lemma needs only the displayed range of $p$ even though the flow argument restricts it further.

## Why it works

Interpolate the dual potentials $F_t=(1-t)u^*+tv^*$ after smoothing. At fixed $y$, $b=-\partial_t^+ F_t^*(y)$ decreases and has mean $u-v$. Hence $b(0)-b(1/2)\le2(b(0)-(u-v))$. Apply the comparable increments of $\psi$ from (4.28). The change of variables $y=\nabla F_t$ converts the derivative of $\psi(b)$ into a cofactor energy for $\ell$.

**CHECKED.** On the first half, restricting $D^2F_t\ge D^2u^*/2$ to $\nabla\ell^\perp$ costs at most $2^{m-1}$ in the determinant. With $|U'|^2\le C_p\psi'$ this controls inverse-Hessian energy for $U(\ell(\nabla u))$. **CITED** weighted Brascamp–Lieb with density $\exp(-[u-\inf u]/M)$ controls variance. **CHECKED** for $x=\ell(\nabla u)$, $z=u-v$, Fenchel gives $0\le x-z\le M$. Cauchy–Schwarz gives $|U(x)-U(z)|^2\le C_p M(\psi(x)-\psi(z))$.

## Limits

Uniform in $L$, not in dimension or oscillation. The source uses inner exhaustion, smoothing and a strictly convex perturbation. I did not audit every limiting step or the ancient-flow classification.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, untested on a fixed number of blocked observables. Compare convex log moment functions on the two volumes after bulk normalization. Reject if their duality defect is extensive or the dimension must grow. A constant offset survives the estimate, so one independent normalization is indispensable.
