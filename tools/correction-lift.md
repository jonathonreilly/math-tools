---
name: Bi-Lipschitz absorption by lifting the correction
does: Absorb a direct summand using a lift of the nonlinear error of a bijection over a projection.
use_when: A linear map can lift the discrepancy from the old coordinate but may have no right inverse.
kind: construction
field: Nonlinear Banach geometry
status: proved
checked: Codex substituted both inverse identities and checked the sum and maximum norm constants.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bi-Lipschitz-Absorption-of-c0-Without-a-Linear-Copy-of-c0-September-26-2026/paper.pdf §2, absorption lemma and §6, radial lift | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Lipschitz-Equivalent-Separable-Banach-Spaces-Need-Not-Be-Linearly-Isomorphic-September-24-2026/paper.pdf §3, weighted graph criterion
found: 2026-12-26
---

## Statement

PROVED. For real Banach spaces E,U,Z let $g:E\oplus_\infty U\to U$ be a bi-Lipschitz bijection with lower bound c>0. Suppose $Q:Z\to U$ is bounded linear of norm q and $K:E\oplus_\infty U\to Z$ is L-Lipschitz with $QK(t,u)=g(t,u)-u$. Then
$$
 F:Z\oplus_\infty E\to Z,\quad F(b,t)=b+K(t,Qb)
$$
is a bijection with
$$
 \mathrm{Lip}(F)\le1+L\max(1,q),\qquad
 \mathrm{Lip}(F^{-1})\le\max(1+Lq/c,q/c).
$$

## Why it works

CHECKED. For d compute $(t,u)=g^{-1}(Qd)$, then $F^{-1}(d)=(d-K(t,u),t)$. Applying Q to the first coordinate gives u. Conversely $QF(b,t)=g(t,Qb)$ recovers both inputs to K. The readout costs $q/c$, proving both inverse coordinate bounds. Q need not be onto.

PROVED. For positively homogeneous g it suffices to give a 1-Lipschitz pointed map $\zeta$ on the unit ball into Z lifting the correction on the sphere. Set $K(x)=\|x\|\zeta(x/\|x\|)$ off zero and zero at zero. Normalized directions differ by ≤ $2\|x-y\|/\max(\|x\|,\|y\|)$, giving $L\le3$. The companion instead uses a Hilbert input to g and a sum norm for the domain of F. With $L=1$ the corresponding bounds are $1+\max(1,q)$ and $1+2q/c$.

## Limits

The identity is exact. A small uniform value error does not ensure inverse uniqueness. A Lipschitz right inverse for Q would be a substantially stronger input. I did not verify every estimate of the molecule completion producing Q.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) · No pressure application without control of the transformed action and Haar density. Even a fixed rescaling in N real dimensions has Jacobian growing exponentially in N.
