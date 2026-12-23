---
name: Discrete root bound for rational sign filters
does: Bound the degree of a rational approximation from relative accuracy at log-separated energies alone.
use_when: Numerators and denominators are controlled at samples but poles between samples cannot be excluded.
kind: bound
field: Rational approximation and open quantum systems
status: proved
checked: Codex checked the common-denominator cancellation, clipped root bound and dyadic construction.
source: https://hexagonmath.org/2612.05772v1 §§2–4, determinants, discrete lower bound and dyadic polynomial
found: 2026-12-22
---

## Statement

PROVED, in spacing notation. Let $v_i>0$, $1\le i\le M$, have pairwise log distances at least $h>0$. Suppose a nonzero complex polynomial $T$ of degree $n$ satisfies $T(-v_i)\ne0$ and $|T(v_i)/T(-v_i)|\le e^{-A}$ for $A>0$. Then
$$n\ge\frac{MA}{A+8/h}.$$
For real samples $r_i=p(v_i^2)/q(v_i^2)$ with $q(v_i^2)\ne0$ and $0\le1-r_i/v_i\le2\varepsilon<1$, use $T(v)=p(v^2)-vq(v^2)$ and $A=\log((1-\varepsilon)/\varepsilon)$ for $0<\varepsilon<1/2$.

Conversely, on $[\gamma,U]$ with $0<\gamma\le U$, set $J=\lceil\log_2(U/\gamma)\rceil$, $P(v)=\prod_{j=0}^J(v+2^j\gamma)^m$ for positive integer $m$. Then $|P(-v)/P(v)|\le3^{-m}$.

## Why it works

The denominator cancels at a sample. A nonzero root $\alpha$ contributes at most $K(s)=\log((1+e^{-s})/(1-e^{-s}))$ at $s=|\log v_i-\log|\alpha||$. Clip each upper bound to $A$. If any exceeds $A$ it pays the full demand, otherwise the sum does. The nearest sample costs at most $A$ even for exact interpolation. The $k$th nearest distance is at least $(k-1)h/2$, so the rest costs at most $(2/h)\int_0^\infty K\le8/h$ by the odd-power series. Summing proves the bound. In the construction one scale lies in $[v/2,v]$ and every other ratio is at most one.

## Limits

You must produce enough good samples. In the source Wick factorization bounds total infidelity, and Cramer's rule on a four-dimensional stationary covariance system bounds degree by $32R+2$ after reflection. I did not audit the full quantum generator or uniqueness proof. A filter can have extremely small absolute rates.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, worth trying as a **lower bound** on the complexity of a proposed finite-range spectral filter. Derive its polynomial degree in a physical transfer variable, then count separated good samples. Stop if the required degree grows beyond the proposed range. An assumed empty interval next to the vacuum would already presume the hard part. This test works equally for abelian filters.
- ARGUED — suited to locality versus preparation accuracy for interacting topological phases only if a rational representation survives interactions.
