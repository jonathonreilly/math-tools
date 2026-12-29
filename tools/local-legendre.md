---
name: Local Legendre coordinates with positive second-kind tails
does: Enclose translated polynomial products and logarithmic moments without global monomial shifts or an unstable forward recurrence.
use_when: Truncated translations cross support boundaries and a log singularity may touch a cell endpoint.
kind: computation-to-proof
field: Analytic number theory
status: proved
checked: Codex checked the ratio telescoping, tail constant and endpoint integral by hand.
source: https://hexagonmath.org/2612.06585v2 §4 affine expansion and Wronskian series
found: 2026-12-26
---

## Statement

PROVED. Use $P_n(1)=1$ for Legendre polynomials. Cut at all support changes. On each cell use $t\in[-1,1]$. If $|u|+h\le1,\ h>0$, the coefficient of $P_k(t)$ in $P_i(u+ht)$ has modulus at most $\sqrt{2k+1}$. Products of expansions integrate diagonally with weights $2/(2k+1)$ before the cell Jacobian. For $c>1$ let $Q_n(c)=\tfrac12\int_{-1}^1 P_n(t)/(c-t)\,dt$. For $M>n\ge0$,
$$0< Q_n/P_n-\sum_{j=n+1}^{M}(jP_jP_{j-1})^{-1}
\le [(M+1)P_M^2(c-c^{-1})]^{-1}$$
with all polynomials evaluated at $c$. For $k\ge1$, $\int P_k(t)\log(c-t)\,dt$ over this interval is $2(Q_{k+1}-Q_{k-1})/(2k+1)$, or $-2/[k(k+1)]$ at $c=1$.

## Why it works

CHECKED. Cauchy–Schwarz and $|P_i|\le1$ control the coefficients. The recurrence with $Q_1=cQ_0-1$ gives $P_j Q_{j-1}-P_{j-1}Q_j=1/j$. Divide and telescope. Induction gives $P_{j+1}\ge cP_j$, while $|Q_j|\le Q_0$, so the residual series is geometric-majorized. Integrate the derivative of $P_{k+1}-P_{k-1}$ for the log. At the endpoint integrate the Legendre differential equation against $\log(1-t)$, leaving $-\int(1+t)P'_k=-2$ before division.

## Limits

Near one, compute the moment at a point and inflate by $\delta\log((c_{\min}+1)/(c_{\min}-1))$ for radius $\delta$ and lower endpoint $c_{\min}>1$, by differentiation. Bounded exact coefficients alone do not ensure interval stability. No replay of the Weil positivity certificates.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. A one-angle enclosure cannot see multiplicities across the spatial slice.
- Riemann hypothesis (2026-12-26) — CITED, used for bounded-support Weil tests. A fixed support cannot cover the criterion at every length.
