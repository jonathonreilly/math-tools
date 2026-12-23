---
name: One cost comparison for every concave weight
does: Control all weighted cost differences by joining a pointwise prefix to a cumulative suffix.
use_when: The cost rates can cross but remaining entropies decay with strictly separated exponents.
kind: comparison
field: Variational spin glass theory
status: proved
checked: Codex checked the endpoint mass, strictness and the direction of both Stieltjes weights
source: https://hexagonmath.org/2612.05883v1 §4.3, comparison for concave weights
found: 2026-12-22
---

## Statement

PROVED reduction. Let $0<q<1$, $b,c\ge0$ integrable on $[0,1]$, $c>b$ a.e. before $q$, $A=\int_0^q(c-b)$. For $q\le t<1$ let $U(t),V(t)$ be the integrals from $t$ to 1 of $c(s)/(1-s), b(s)/(1-s)$ respectively. Assume finite $U(q)\ge V(q)>0$, $c\ge\rho U$, $b\le\eta V$ a.e. on the suffix, $\rho>\eta>0$. For any nonincreasing concave polygonal $J$ positive on $[0,1)$ and either positive at 1 or equal to $1-t$ near 1,
\[
 \int_0^1 (c-b)/J-A/J(0)
 \ge \lim_{t\uparrow1}\frac{1-t}{J(t)}\,[U(q)-V(q)].
\]
Among $J_p=\min(1-p,1-t)$ for $0\le p<1$, equality holds exactly at $p=q$.

## Why it works

CHECKED. Subtract the initial charge on the prefix to get weight $1/J(t)-1/J(0)\ge0$. Set $\Delta=U(q)-V(q), z=(1-t)/(1-q)$. The rate bounds integrate to $U(t)\le U(q)z^\rho$, $V(t)\ge V(q)z^\eta$. Hence the cumulative suffix difference $D(t)=\Delta-U(t)+V(t)$ is at least $\Delta(1-z^\rho)+V(q)(z^\eta-z^\rho)>0$ inside. Concavity makes $\chi=(1-t)/J$ nonincreasing. Integration by parts leaves the stated boundary term and $\int D(-d\chi)$. For $p<q$ the prefix is strict and for $p>q$ the latter integral is strict.

## Limits

The paper gets $\rho=1/(2\log2)$ from a tilted binary spin diffusion and $\eta=2/3$ from a truncated normal. The abstract comparison does not provide those estimates. I did not audit all stochastic controls or rounding.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · Open. Try signed bulk-subtracted derivatives of the torus pressure against one shared scale profile. First test the cumulative sign after a proposed joining scale. A change of sign or a prefix cost varying with the cutoff defeats this certificate. The physical weight must belong to the stated cone.
