---
name: Selecting one sine mode between moving zeros
does: Turn a strict growth bound for a perturbed backward heat equation into a single lower asymptotic frequency.
use_when: A moving Dirichlet interval generates small first derivatives and direct bounds on the high frequencies are missing.
kind: decay-and-gaps
field: Parabolic equations
status: proved
checked: CHECKED by hand the gauge substitution, energy fraction inequality and exclusion of the threshold mode.
source: https://hexagonmath.org/2612.08122v1 §9, Lemmas 9.1–9.2
found: 2026-12-26
---

## Statement

PROVED. On $[-1,1]$ for all large $T$, let complex $V$ with continuous $V,V_T,V_x,V_{xx}$ vanish at both endpoints and solve
$$V_T=-\kappa V_{xx}+(p_0+p)V+(\varepsilon_1 x-i\varepsilon_2)V_x.$$
Here $\kappa,p_0,\varepsilon_1,\varepsilon_2$ are real continuous functions of time, $\kappa\ge\kappa_0>0$, $p$ continuous, and $|\varepsilon_1|+|\varepsilon_2|+\|p\|_\infty\le h(T)$ with $h$ continuous, integrable and tending to zero. Set $E=\|V\|_2^2>0$, $V_j=\langle V,\sin(j\pi(x+1)/2)\rangle$, $\lambda_j=(j\pi/2)^2$, $\Omega_j'=\kappa\lambda_j+p_0$. If $E e^{-2\Omega_i}\to0$ for an integer $i\ge1$, some $1\le j<i$ satisfies $|V_j|^2/E\to1$ and $|V_j|\asymp e^{\Omega_j}$.

For an entire heat solution $F_T=F_{zz}/2$ vanishing at $A(T)\pm ib(T)$ with real $C^2$ paths and $b>0$, take
$$V=e^{-bb'x^2/2+ibA'x} F(T,A+ibx).$$
Then $\kappa=1/(2b^2)$, $p_0=-(A')^2/2-b'/(2b)$, both drift errors vanish, and $p=-bb''x^2/2+ibA''x$. Check the bounds before applying the lemma.

## Why it works

CHECKED. The imaginary coordinate reverses the heat sign. Differentiation of the exponential cancels the moving first derivative. In the general equation integrate by parts onto the fixed sine to get $V_j'=\Omega_j' V_j+O_j(h\sqrt E)$. Meanwhile
$$E'\ge(2\kappa-|\varepsilon_2|)\|V_x\|_2^2+(2p_0-O(h))E.$$
For the energy share $\sigma_i=1-\sum_{j\le i}|V_j|^2/E$, retain the low eigenvalues exactly and bound all others below by $\lambda_{i+1}$. Subtraction gives $\sigma_i'\ge 2\kappa_0(\lambda_{i+1}-\lambda_i)\sigma_i(1-\sigma_i)-C_i h$. Each closed interior interval can eventually be crossed only upwards, so every fixed share tends to zero or one. Limit one at $i$ forces growth beyond the assumed ceiling. The first share with limit zero picks a single mode. Its logarithmic amplitude has integrable error, excluding $i$ itself.

## Limits

CHECKED. Mere convergence of the error to zero loses amplitude comparability, as a scalar potential $1/T$ shows. This mechanism uses a fixed Dirichlet spacing and a growth ceiling. The paper also permits approximate gauge velocities when the true path accelerations are difficult to bound.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED, no direct use. An expanding segment gives $\kappa\to0$. Assuming the required spacing in a transfer spectrum can already assume the desired gap. Test the first two rates in a free massless box before attempting a moving-boundary reduction.
- Bounded-input MMSE conjecture (2026-12-26) · PROVED application in §§9–10. A lower frequency makes the transform of a tail difference exponentially smaller than the reference transform.
