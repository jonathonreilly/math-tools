---
name: Trace loss from the response of a hidden pairing
does: Bound a doubled-period trace defect by a path integral of conditional covariances of one binary label.
use_when: An exchange of two copies can be implemented continuously inside a slab but a direct swap has vanishing acceptance.
kind: decay-and-gaps
field: Transfer operators and statistical mechanics
status: conditional
checked: CHECKED by Codex by hand on the conditional law, exact symmetrization, Wilson interpolation and a binary scaling test.
source: https://hexagonmath.org/pdf/2612.08195v1 pp. 44–47 §3.5 Lemma 3.5 and pp. 79–81 §§5.9–5.10 for motivation only, derivation in ../work/response.md
found: 2026-12-26
---

## Statement

CHECKED derivation here. The source proves a loop coupling and a capped recursion for spins. It does not state this criterion. Let \(T\) be a strictly positive real symmetric continuous kernel on a compact space with probability measure, \(D=2m\ge4,\ B=T^m,\ Z=\operatorname{Tr}T^D\). On \(z=(x_1,x_2,y_1,y_2)\) set \(P=B(x_1,y_1)B(x_2,y_2)\), \(\tau z\) exchanging the \(y\)'s, \(Q(dz)=P^2 dz/Z^2\) relative to product measure.

Use positive half-path weights \(k_t(z,h)\), integrated over hidden variables to \(K_t(z)\), with \(K_0=P,\ K_{1/2}=K_{1/2}\circ\tau\). Assume smooth dependence with bounded score \(A_t=\partial_t\log k_t\), continuous positive integrated kernels and differentiation under the integral. At fixed \(z,t\), give the two signs and their hidden paths weights \(k_t(z,h),k_t(\tau z,h)\) respectively, using the same reference measure for both and **one joint normalizer**. Put \(b_t=E[\sigma\mid z,t]\), \(c_t=\operatorname{Cov}(\sigma,A_t\mid z,t)\) with the score evaluated in the chosen branch. Then
\[
 \sqrt{1-\operatorname{Tr} T^{2D}/Z^2}
 \ \le\int_0^{1/2}\left\|\frac{\sqrt2\,c_t}{(1+b_t^2)^{3/2}}\right\|_{L^2(Q)}dt
 \ \le \sqrt2\int_0^{1/2}\|c_t\|_{L^2(Q)}dt.
\]

## Why it works

CHECKED. \(b'_t=c_t\) by differentiating the joint normalization. Set \(d_t=\sqrt2 b_t/\sqrt{1+b_t^2}\), zero at the far endpoint. At zero \(d_0=(P-P\circ\tau)/\sqrt{P^2+(P\circ\tau)^2}\). Since its square is symmetric, integrating against \(Q\) averages the two denominators away, giving exactly \(1-\int P(P\circ\tau)/Z^2\). The cross product closes one path of length \(2D\). Integrate \(d'_t\) and use the triangle inequality in \(L^2\). Only the response that distinguishes the pairings contributes.

For one cut strictly inside the half path, raise the straight product of two transitions to \(1-t\) and the crossed product to \(t\). The rest of the two paths is unchanged. At \(1/2\) exchange everything after the cut to prove the symmetry. The score is the log ratio on that cut. When transitions are themselves positive integrals, do this before integrating if the hidden-path exchange has the required symmetry.

## Limits

A tiny acceptance probability disappears from the formula, but sampling both pairings and controlling the full integral can still be difficult. Keep the length integral. A uniform-in-parameter or integrated squared-speed estimate can diverge even when this bound works. See the [worked example and Wilson observable](../work/2026-12-26/b08/response.md).

## Tried on

- Yang–Mills (2026-12-26). CHECKED finite reduction, open estimate. On each of the four rectangles it suffices that \(L=\int_0^{1/2}\|c_t\|_2\,dt\le 1/\sqrt{3002}\). Test a pair of traced spatial winding contrasts on the two ends. If the integrated absolute projection on one normalized contrast exceeds this limit, reject the common per-rectangle allocation. A proof using only the symmetries of a circle convolution cannot work.
- Binary chain (2026-12-26). CHECKED. When the second eigenvalue is \(2^{-12/D}\), the length passes uniformly as \(D\) grows. The integral of squared speed diverges at centered microscopic cuts. The first inequality is an equality in this example. See also the [finite gauge checks](../work/2026-12-26/b08/finite.md) with coefficient bounds.
