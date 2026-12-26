---
name: A two-tail slope bound for characteristic-function losses
does: Forces a low-density steep region when a smooth stationary encoder separates two dense modes.
use_when: A one-dimensional weighted Dirichlet cost competes with a bounded spectral matching force.
kind: bound
field: Variational machine learning
status: proved
checked: CHECKED by Codex for the force constant, zero boundary flux and core subtraction
source: https://arxiv.org/pdf/2612.41268#page=20 (Proposition 1, equations (8)–(10) and (13)–(15), pp. 20–23)
found: 2026-12-26
---

## Statement

**PROVED.** Let $p$ be a smooth positive probability density on $\mathbb R$ with finite Poincaré constant, $q=p$ or $p*N(0,\sigma^2)$ with CDF $F_q$. Fix $0<\lambda<1$, $T,\sigma>0$, $B\in\{1,2,\ldots,\infty\}$ with $1/\infty=0$. Put $w=e^{-t^2/2}$ and $\phi=\int e^{it f}q$. At any smooth stationary point of finite Dirichlet energy for
$$\frac{(1-\lambda)\sigma^2}{2}\int p(f')^2+2\lambda\int_0^T w\left(|\phi-w|^2+B^{-1}(1-|\phi|^2)\right)dt,$$
$$p(x)|f'(x)|\le K\min(F_q(x),1-F_q(x)),\qquad K=\frac{8\lambda(1-1/(2B))}{(1-\lambda)\sigma^2}.$$
If $p\ge p_0>0$ on two radius-$\delta$ intervals about $m_1<m_2$, $d=m_2-m_1>2\delta$, and $\Delta=|f(m_2)-f(m_1)|>Md$ for $M=K/(2p_0)$, then some point in the intervening open gap has $|f'|\ge(\Delta-2\delta M)/(d-2\delta)>M$.

## Why it works

**CHECKED.** Differentiate the squared complex modulus using a conjugate. The mismatch has size at most $2-1/B$ after the batch correction. Since $\int_0^T tw\,dt<1$, the Euler equation yields $|(pf')'|\le Kq$. The flux is integrable by Cauchy–Schwarz and its derivative is integrable, so both limits vanish. Integrate from each end and deduct the two core displacements before applying the mean value theorem.

## Limits

The result allows mode collapse. It does not certify trained high-dimensional networks. Poincaré control is not used in this particular deduction. The paper's separate Lean artifacts and training experiments were not replayed.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. An effective scalar density would need a proven bounded force and would still miss other channels.
