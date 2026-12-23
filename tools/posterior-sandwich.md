---
name: Gaussian interpolation for entropic self-coupling
does: Bracket the optimal entropy-penalized replica overlap by divergences from Gaussian noise.
use_when: A coupling must preserve both marginals and the overlap is a positive inner product.
kind: comparison
field: Probability and optimal transport
status: proved
checked: CHECKED by Codex — differentiated the scaling equation and checked both spectral signs for finite support.
source: https://hexagonmath.org/2612.05708v1 — §§1–2, especially Observation and interpolation
found: 2026-12-22
---

## Statement

PROVED. For $X\sim p$ on $\mathbb R^d$ with finite second moment, $G$ an independent standard Gaussian and $h\ge0$, put $D(h)=D_{\rm KL}(\mathcal L(\sqrt h X+G)\Vert\mathcal L(G))$. Over couplings with both marginals $p$ let
$$T(h)=\sup_\pi\{h\,E_\pi X\cdot X'-D_{\rm KL}(\pi\Vert p\otimes p)\}.$$
Then $2D(h)\le T(h)\le D(2h)$. Both bounds are strict for nonconstant input and $h>0$.

## Why it works

For finite support the optimizer has density $a_i a_j e^{s x_i\cdot x_j}$ relative to the product. Its conditional matrix $K$ is a positive self-adjoint contraction in $L^2(p)$ by tensor expansion and Jensen. CHECKED. In direction $dp=pu$ differentiating the row sums gives $(I+K)d\log a=-Ku$. Thus the Hessian of $-2p\cdot\log a$ is $2\langle u,K(I+K)^{-1}u\rangle_p$.

Run the posterior $p_t$ of $tX+B_t$ with $s=h-ct$ until $s=0$. The posterior diffusion coefficient is $p_t(x)(x-m_t)$ for mean $m_t$. Itô gives drift $-c|m_t|^2$ plus the centered quadratic form of $K/(I+K)-cK$. For eigenvalue $z$ this last multiplier is $-z^2/(1+z)$ at $c=1$ and $z(1-z)/(2+2z)$ at $c=1/2$. Integrate using $2D(t)=\int_0^t E|m_v|^2\,dv$.

## Limits

Finite support makes the differentiations local in the simplex. General approximation and strictness in the limit were not checked. Indefinite rewards lose the signs.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. Untested. Use a vector of gauge-invariant slice observables with a replica reward. First compare the actual gluing density with the scaled exponential kernel. A required correction extensive in the number of lattice links defeats the box test.
