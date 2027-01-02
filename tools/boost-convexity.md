---
name: Convexity along hyperbolic flows and a flat energy perturbation
does: Force a strict directional derivative away from a prescribed zero set while preserving all jets on it.
use_when: An invariant energy has unwanted critical orbits and an auxiliary density transforms by a common hyperbolic flow.
kind: rigidity
field: Geometric analysis
status: proved
checked: Codex checked the Hessian argument, sharp threshold and location of the flat cutoff.
source: [Conformal balancing and knot energies with great-circle critical set](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.75/knot-energies.pdf) · §2, pp. 2–3, Theorem 1.2 and Lemmas 2.1–2.2, §4 equation (4.2) and Remark 4.2
found: 2026-12-29
---

## Statement

PROVED. For a smooth embedded closed curve $x$ in the unit $S^3$, arclength $s$, $k=x_{ss}+x$, let $B_t$ flow by $e-\langle e,x\rangle x$ for fixed unit $e$. For $H_p=\int |k|^p ds$ and $p\ge2$,
$$\partial_t^2 H_p(B_tx)\ge(p-1)H_p(B_tx).$$
For $H=\int |k|^4\exp(-1/|k|^2)\,ds$ with zero extension the factor is 3. Given a smooth boost-invariant energy $M$ critical on great circles, set $J(x)=\partial_t H(B_tx)|_0$. For $\epsilon>0$, $E=M+(2\epsilon/\pi)\arctan J$ differs uniformly by at most $\epsilon$, agrees to all orders there and has exactly those critical curves.

## Why it works

PROVED pullback. Put $z=e\cdot x$, $N=e-zx-z_sx_s$, $D=\cosh t+z\sinh t$, $v=Dk+N\sinh t$. The arclength becomes $ds/D$ and the curvature norm becomes $|v|$.

CHECKED. $W=(v,D)$ has $W''=W$ and $D>0$. The density $G=r(|v|)^2/D$ is the supremum of $2\lambda r(|v|)-\lambda^2D$ over $\lambda\ge0$. Both $r(a)=a^{p/2}$ and $a^2e^{-1/(2a^2)}$ are convex increasing. Thus $(G\circ W)''\ge dG(W)[W]$, equal on the right to $(p-1)G$ or $(3+2/|v|^2)G$ away from zero. Integrate and use the flow law to get $\partial_t E(B_tx)|_0\ge6\epsilon H/[\pi(1+J^2)]$. Flatness belongs **inside** the integral so that even $J=0$ away from the target gives a positive derivative.

## Limits

CHECKED. A great circle perpendicular to $e$ gives $2\pi\sinh^p t/\cosh t$ for $t>0$. Its second derivative divided by its value is $2p-3$ at $\tanh^2t=p/2$ for $0<p<2$. A full jet and uniform value control do not preserve the critical set. I did not reprove smoothness of the Möbius energy.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, failed for direct perturbation. A per-plaquette error $\epsilon$ allows a log-partition error of order $\epsilon D^4$. Jet agreement near the identity gives no uniform bound on the difference of volumes. A boost of Haar variables would also need the Jacobian.
