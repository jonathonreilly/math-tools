---
name: Gauge derivatives as a lower bound on the Hessian
does: Gives a per-link Ricci contribution for invariant functions by testing vertical directions near the link.
use_when: Bochner loses too much curvature and the quantity being differentiated is invariant under vertex rotations.
kind: bound
field: Differential geometry and gauge theory
status: proved
checked: CHECKED the direct trial field proof for invariant gradients and the relative Fisher evolution. No kernel run.
source: https://airr.science/papers/ARR-2026-6TP1Y9GH0F9FKVQ7/ · Lemma 2.1, Theorem 1 and proof of Theorem 2(b), pp. 4–9. The estimate without the finite-volume correction on gradients is derived here.
found: 2027-01-01
---

## Statement

**CHECKED.** On the nearest-neighbor periodic $d$-dimensional grid with every period at least five, $d\ge2$, give the links values in a compact connected Lie group with bi-invariant metric. Take the product metric. For smooth $u$ invariant under $U_{ij}\mapsto g_iU_{ij}g_j^{-1}$, every configuration and edge $e$ satisfy
$$
 \sum_f \|\operatorname{Hess}_{ef}u\|_{\rm HS}^2\ge
 c_d\operatorname{Ric}_G(\nabla_e u,\nabla_e u),\qquad
 c_d=\frac{2q(q+1)}{q^3-q^2-1},\quad q=2d .
$$
Any nonnegative sum with edge weights is allowed. This concerns actual gradients at the given configuration, including configurations with stabilizers.

## Why it works

**PROVED · Source identity.** Use right trivialization at $e=ij$. Let $(D\phi)_{ij}=\phi_i-\operatorname{Ad}(U_{ij})\phi_j$. Differentiating invariance along $Z$ supported at $e$ gives
$$
 H(Z,D\phi)=\tfrac12\langle[Z_e,\phi_i+\operatorname{Ad}(U_e)\phi_j],\nabla_e u\rangle .
$$
**CHECKED · Direct test.** Choose $\phi_i=\xi$ and transport it across $e$, then to the other neighbors of each endpoint with amplitude $a$ collinearly and $b$ transversely, zero farther out. Freeze these values in the identity. The $q-2$ edges joining transverse pairs each cost at most $4b^2\|\xi\|^2$. Counting the outgoing edges gives
$$
 \|D\phi\|^2\le2[(q-1)-2a-2(q-2)b+qa^2+(q-2)(q+1)b^2]\|\xi\|^2.
$$
At $a=1/q,\ b=1/(q+1)$ the map $\xi\mapsto D\phi$ has squared operator norm at most $4/c_d$. Compose the Hessian row with that map. Its new squared Hilbert–Schmidt norm is $\sum_{A,B}\langle[A,B],\nabla_eu\rangle^2=4\operatorname{Ric}_G(\nabla_eu,\nabla_eu)$ in orthonormal bases. Use $\|HT\|_{\rm HS}\le\|H\|_{\rm HS}\|T\|_{\rm op}$.

## Limits

**CHECKED.** This drops the paper's finite-size loss for this Hessian estimate. It does not improve the least eigenvalue of the unrestricted Green matrix. The result vanishes for an abelian group. A potential Hessian of unbounded negative size can defeat the fixed gain.

## Tried on

- Yang–Mills mass gap (2027-01-01) · **CHECKED · Open.** Heat opposite-cut conditional and marginal densities $f_t,g_t$ in the second variable with $\Delta$, and put $r=\log(f_t/g_t)$. In three spatial dimensions for $SU(2)$ in Hilbert–Schmidt metric, the derivative of $J=E|\nabla r|^2$ is at most $-2(263/179)J+4E[\operatorname{Hess}\log g_t(\nabla r,\nabla r)]$. Check the weighted term against $(263/358)J$ first. Above that level this bound alone gives no decay. A uniform initial or integrated budget is also needed.
