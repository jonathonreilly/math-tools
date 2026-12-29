---
name: Continue a reciprocal transform to a moving decay boundary
does: Recover analytic dependence of a directional decay rate from real-parameter pole data.
use_when: Complex perturbation theory is available near zero tilt but renewal kernels are controlled only at real parameters.
kind: decay-and-gaps
field: Ising correlations
status: proved
checked: CHECKED coefficient interpolation and invertibility of the normal system (assistant)
source: https://mathpreprints.org/TWLTR.KLZBN/v2.pdf Proposition 3.5, Lemma 4.1 and §4.2, pp. 15–19
found: 2026-12-26
---

## Statement

PROVED. Let $U$ be a complex ball centered at real $u_0$, $I=U\cap\mathbb R^k$, and $D\subset\mathbb C^d$ a connected open set containing a ball $D_0$ and a real point $x_0$. Suppose $F$ is bounded on $(U\times D_0)\cup(I\times D)$, holomorphic on the first part and in $x$ on each real-parameter slice. For $u\in I$ let $W_u$ be compact convex bodies. In a fixed real ball about $x_0$, assume $F$ is real, positive exactly in their interiors and zero exactly on their boundaries. At $u_0$ assume $x_0\in\partial W_{u_0}$, nonzero gradient and positive principal curvatures there. Then $\max_{x\in W_u}s\cdot x$ is jointly real analytic near $(u_0,s_0)$ for the outer unit normal $s_0$.

## Why it works

PROVED. Take $F=1/\widehat G$ in a renewal formula $\widehat G=A/(1-H)+B$ with nonzero $A$ at $H=1$. Continue the reciprocal. A Taylor coefficient of order $n$ in $x$ costs $Mr^{-n}$ for complex $u$ but only $MR^{-n}$ on the real slice with $R>r$. The two-constants theorem gives radius $R^{1-\epsilon}r^\epsilon$ on a smaller parameter ball independent of $n$. Chain finitely many overlapping polydisks.

CHECKED. Solve $F=0,\ \nabla F+\lambda s=0$. A Jacobian null vector has spatial part tangent. The definite tangential Hessian then forces that part to vanish, and so the multiplier variation vanishes. Convexity makes this local solution a support point.

## Limits

A common bounded continuation domain is essential. The paper uses a fixed cone and exponential tails to get it. I did not verify the uniform renewal construction. Analyticity on the positive-mass side alone gives no uniform lower bound at an endpoint.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · Untested. For a glueball pole first test whether the reciprocal has a mesh-independent neighborhood and nonvanishing normal derivative in physical units. A continuum threshold or vanishing residue can invalidate this route. No initial gap estimate follows.
