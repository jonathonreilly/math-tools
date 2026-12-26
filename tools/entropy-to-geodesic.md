---
name: Weak Hessian comparison on a prescribed geodesic
does: Transfer a distributional upper Hessian bound with a variable right side to every minimizing geodesic.
use_when: An almost-everywhere comparison misses a chosen path of zero reference measure.
kind: comparison
field: Synthetic Ricci curvature
status: proved
checked: CHECKED by Codex by deriving the tilted entropy inequality, the endpoint limit and the sign on a quadratic.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Weak-Hessian-bounds-along-every-geodesic-in-RCD-spaces-September-24-2026/weak-hessian-geodesics.pdf §§ 3–5, bounded drift, variable curvature and localization to a prescribed geodesic, Theorem 1.1
found: 2026-12-22
---

## Statement

PROVED. Let $(M,d,m)$ be complete separable with full support, finite measure on bounded sets, satisfying $\mathrm{RCD}(K,N)$ (unreduced curvature-dimension bound and quadratic Cheeger energy), $K\in\mathbb R$, $1<N<\infty$. Let $F$ be bounded globally Lipschitz and $G$ bounded continuous. Use the nonpositive Laplacian. For each compactly supported bounded Lipschitz $g\in D(\Delta)$ with $\Delta g\in W^{1,2}$ put $Y=\nabla g$. Assume for all nonnegative compactly supported Lipschitz $h$ that
$$
 -\int (Yh+h\Delta g)YF\,dm
 -\int h\langle\nabla F,\nabla(|Y|^2/2)\rangle\,dm
 \le\int hG|Y|^2\,dm .
$$
For every constant-speed minimizing $\sigma:[0,1]\to M$ of length $\ell$, $(F\circ\sigma)''\le\ell^2G\circ\sigma$ distributionally. Equivalently on each reparametrized subsegment $\tau$ of length $L$,
$$
 F(\tau_t)\ge(1-t)F(\tau_0)+tF(\tau_1)
 -L^2\int_0^1(\min(s,t)-st)G(\tau_s)\,ds.
$$

## Why it works

Weight $m$ by $e^{\lambda F}$. The integrated Bochner form changes by minus the weak Hessian of $\lambda F$ tested at the weighted multiplier. Use the original heat resolvent for Lipschitz drift, close in the common generator graph norm, then use the CITED variable Bakry–Émery to entropy comparison, with curvature $K-\lambda G$.

CHECKED. Use normalized restrictions to shrinking endpoint balls of a strict interior subsegment. CITED nonbranching makes that subsegment unique by splicing. Properness then forces the transport paths to converge to it. Choose $\lambda_j\ge j(1+|E_0|+|E_1|)$ for the unweighted endpoint entropies. Weighted entropy is $E_t-\lambda_j\int F\,d\mu_t$. After rearrangement the leftover lower bound is $(E_t-(1-t)E_0-tE_1+KC_t)/\lambda_j$, where $C_t$ averages the Green kernel times squared speed. Its liminf is nonnegative by $E_t\ge-\log m(Q)$ on a common compact $Q$ and bounded speeds. For $G=1$ the kernel integral is $t(1-t)/2$, exactly the chord deficit of a quadratic with second derivative $L^2$.

## Limits

Do not assume the original tests keep a Sobolev Laplacian under drift. The graph-norm step avoids this. I did not rebuild the cited curvature equivalences or nonbranching theorem. An arbitrary single geodesic between nonunique endpoints need not be selected by shrinking balls at those endpoints.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. On a compact link manifold this would propagate an existing weak upper bound. Testing at smooth commuting backgrounds already exposes directions with no strict curvature gain. The procedure supplies no bound on the trace or its cutoff dependence.
