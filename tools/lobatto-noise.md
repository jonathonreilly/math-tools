---
name: Positive extremizers for noisy polynomial moments
does: Compute exact worst-case error in a Chebyshev moment by lifting a norming direction to two probabilities.
use_when: Known mass, noisy raw powers and a bounded oscillating polynomial contrast.
kind: bound
field: Approximation theory
status: proved
checked: Codex verified the parity projection and the mass normalization by hand
source: https://hexagonmath.org/2612.08372v1 Theorem 1, pp. 1–2
found: 2026-12-26
---

## Statement

PROVED. Let $n\ge1$, $a<b$, and either $a=-b$, $a\ge0$ or $b\le0$. A probability on $[a,b]$ supplies moments $1$ through $n$ with additive errors $\|(\eta_k/w_k)\|_p\le\sigma$, $w_k>0$, $1\le p\le\infty$, $\sigma\ge0$. For $f=T_n((2x-a-b)/(b-a))=\sum c_k x^k$, $T_n(\cos u)=\cos(nu)$, the minimax absolute error in $\int f$ equals $\min(1,\sigma A)$ with $A=\|(w_k c_k)_{k=1}^n\|_q$, $1/p+1/q=1$.

## Why it works

Use either the coefficient sum including the known constant or zero. To see optimality, take $d$ of unit weighted noise norm with $\sum c_kd_k=A$, zero on vanishing coefficients and matching the others in sign. Put $L(x^k)=d_k$, $L(1)=0$. At the increasing extrema $x_i$ let $\ell_i$ be the Lagrange basis and $\nu=\sum L(\ell_i)\delta_{x_i}$. Then $\int f\,d\nu=A$ and $\nu$ has the desired moments.

CHECKED. For $P=\prod(x-x_i)$, $P'(x_i)$ has sign $f(x_i)$. In a one-sided interval the coefficients of $P/(x-x_i)$ have the weak signs of $f$ by root location. In the symmetric interval its parity-$n$ projection is $xP/(x^2-x_i^2)$ by reflection, interpreted as $P/x$ at zero. The remaining roots occur in opposite pairs or at zero. This gives the required signs on the degrees that count. Thus $|\nu|([a,b])=A$, $\nu^\pm$ each weigh $A/2$. With $t=\min(\sigma,1/A)$, $2t\nu^\pm+(1-tA)\delta_a$ have a common midpoint reading and target half-distance $tA$.

## Limits

The sign test may fail across zero without symmetry. Extra powers or correlated errors change the experiment. The later adaptive bounds were not independently verified.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, worth testing as an error budget. Use $x=e^{-\tau E}$ in a normalized vacuum-subtracted spectral measure on $[0,1]$. For equal coordinate tolerances, $A=|T_n(-3)|-1$ by alternating coefficients. Reject a proposed high-degree filter if its input tolerance times this factor reaches one. Correlated Wilson constraints could exclude the worst-case pair. No such exclusion was proved.
