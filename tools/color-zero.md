---
name: Recovering a formal zero color from positive integer samples
does: Interpolates a root-of-unity Taylor coefficient from half as many colors as the derivative order plus rounding.
use_when: A terminating product uses symmetric shifts by a color and the unshifted specialization is an infinite series.
kind: algebraic
field: Quantum knot invariants
status: proved
checked: CHECKED by Codex the uniform truncation, degree, and interpolation weights for arbitrary Laurent coefficients.
source: https://arxiv.org/pdf/2612.41011v1 §3.1 Lemma 3.1, p. 5 and §3.2, pp. 5–7
found: 2026-12-26
---

## Statement

**PROVED** for the Habiro expansion of a knot. **CHECKED** product form. Let $C_r(q)$ be Laurent polynomials over $\mathbb C$, independent of the color $N$, and set
$$J_N(q)=\sum_{r=0}^{N-1} C_r(q)\prod_{j=1}^r(1-q^{j+N})(1-q^{j-N}),\qquad
H(q)=\sum_{r\ge0} C_r(q)\prod_{j=1}^r(1-q^j)^2.$$
At a primitive $M$th root $\zeta$ put $q=\zeta e^h$. For $p\ge0$ an integer and $d=\lfloor p/2\rfloor$, the coefficient $[h^p]J_N$ on positive multiples of $M$ is a polynomial in $N^2$ of degree at most $d$. Its value at zero is $[h^p]H$. In particular use any $d+1$ distinct such $N_i$ with weights $\prod_{\ell\ne i}N_\ell^2/(N_\ell^2-N_i^2)$.

## Why it works

**CHECKED.** Each paired factor equals $(1-q^j)^2-q^j(2\cosh(Nh)-2)$. A power $N^{2a}$ costs at least $2a$ powers of $h$. Every $M$th position costs at least two powers even in the constant term. Thus all sums can stop before $M(d+1)$, including samples with $N$ smaller than this cutoff since $j=N$ annihilates the excess terms. Substituting zero in that single polynomial recovers the squared product. The weights are Lagrange basis values at zero.

## Limits

The formal value is not obtained by substituting into an empty finite sum. Variable $C_r$ or colors outside the progression can spoil parity. The knot expansion itself is CITED. I did not check the subsequent radial asymptotics.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) — No direct use. Wilson representation sums do not have the terminating paired factors. A zero of a finite-order perturbation series alone cannot control the positive trace tail.
