---
name: Sharp power tails at a continued-fraction cusp
does: Recover the tail constant of a power singularity multiplied by an unbounded oscillatory factor.
use_when: The logarithmic error contains the next Gauss iterate with a coefficient shrinking linearly at the cusp.
kind: bound
field: Metric number theory
status: proved
checked: Codex checked §4 by a dyadic moment argument with a fixed neighbourhood. External integrability inputs were not verified.
source: https://hexagonmath.org/2612.06577v1 §4 Theorem C steps 1–3
found: 2026-12-26
---

## Statement

PROVED for the Wilton cylinders in §4. CHECKED in this generality. Let $\alpha,C,j>0$, $K\ge0$, and let $x(t)$ be a monotone $C^1$ coordinate on $0<t<t_0<1/2$ with bounded derivative and $|x'(t)|\to j$. Suppose almost everywhere
$$
 f(x(t))=Ct^{-\alpha}\exp E(t),\qquad
 |E(t)|\le b(t)+Kt|W(\{1/t\})|
$$
for measurable functions, with $b$ bounded and tending to zero and $\int_0^1 e^{\eta |W|}<\infty$ for some $\eta>Kt_0/\alpha$. Then the length in this image on which $f>\lambda$ is asymptotic to $j(C/\lambda)^{1/\alpha}$ as $\lambda\to\infty$. Disjoint finitely many such neighbourhoods with the same exponent add their constants if $f$ elsewhere has a finite absolute moment of order $>1/\alpha$.

## Why it works

CHECKED. Choose $q>1/\alpha$ with $qKt_0\le\eta$. For nonnegative integrable $g$ and $0<u\le t_0$, substitution $t=1/(k+w)$ gives
$$
 \int_0^u g(\{1/t\})dt\le\|g\|_1\sum_{k\ge\lfloor1/u\rfloor}k^{-2}\le4u\|g\|_1 .
$$
Set $s=(C/\lambda)^{1/\alpha}$. On $0<t<Ls$ for fixed $L>1$, the mean absolute error in the exponent tends to zero by this bound with $g=|W|$. In $t/s$ coordinates the exceedance indicator thus tends in measure to $\mathbf1_{(0,1)}$ since the limiting threshold has a null boundary. This contributes $js+o(s)$. On each truncated shell $u<t<2u$ starting with $u=Ls$, Markov and the bound with $g=e^{\eta |W|}$ give length $O(u(s/u)^{\alpha q})$. Their sum is $O(sL^{1-\alpha q})$. Send $L$ to infinity. The complement follows by Markov.

## Limits

CITED inputs in §4 include exponential integrability of the Brjuno majorant and the moment bound away from dominant cusps. For the left side of $a/c$ the paper takes $\alpha=2/a$, $j=1/c^2$, and fixes $C$ using rational neighbours. The stated absolute Jacobian handles either orientation. The left parametrization printed there has negative signed derivative. Removing open left neighbourhoods also leaves their rational endpoints in the complement. Use one-sided integrability on the remaining intervals and ignore singleton endpoints. The local argument alone proves no such background estimate.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. For an action singularity on a commuting locus first check a shell moment strictly above the critical index. A bare critical moment cannot make the outer sum converge. No Wilson reduction to this dynamical coordinate is known here.
