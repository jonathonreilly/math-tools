---
name: A centered Chebyshev sieve on an untested band
does: Makes a prime-free sequence pass strong divisor tests and a prescribed subpower range of Möbius tests.
use_when: One class of observables never reaches a whole band of coordinates.
kind: counterexample
field: Analytic number theory
status: proved
checked: CHECKED polynomial bounds, model tail and main-term cancellation by hand.
source: https://hexagonmath.org/2612.05749v1 §§2–3, Chebyshev kernel, centering and rounding
found: 2026-12-22
---

## Statement

PROVED. Given $E(x)\ge1$ with $\log E(x)=o(\log x)$, there is one sequence $a_n\in\{0,2\}$ vanishing at every prime such that for all fixed $0<\nu<1$ and $A,B>0$,
$$\sum_{q\le L}\tau(q)^B\max_{J\subset[1,x]}\left|\sum_{n\in J,\ q\mid n}b_n\right|\ll x(\log x)^{-A}$$
for $(L,b)=(x^\nu,a-1)$ and $(E(x),\mu a)$. Here $J$ runs over intervals, $\tau$ counts divisors and $\mu$ is Möbius. Constants may depend on $E,\nu,A,B$.

## Why it works

PROVED. On dyadic $(X,2X]$ take $Y=\max(e^{\sqrt{\log X}},\sup_{X\le t\le4X^2}E(t))$. Count distinct prime factors in $(Y,Y^4]$ by $N$, bounded by $M=\lceil\log(2X)/\log Y\rceil$. Put $k=\lceil\sqrt{8M}\rceil$ and
$$G(t)=M[1-T_k(1-2t/M)]/(2k^2t),\qquad G(0)=1,$$
using first-kind Chebyshev polynomials. Center against $N_*$, the sum of independent Bernoullis of means $1/(p+1)$ over that band. Set $c=\mathbb EG(N_*)$, $P=(G-c)/(1-c)$.

CHECKED. On integers $1\le t\le M$, $0\le G(t)\le1/(8t)$. Newton differences through degree $k-1$ are bounded by $2^j$ for large $M$, so $|G(t)|\le3^t$ at every nonnegative integer. Above $M$ the expected error is at most $2^{-M}\mathbb E6^{N_*}=O(2^{-M})$ by CITED Mertens. Thus $c\le11/32+o(1)$ and $|P|\le1$ on the required range. Expand $P(N)$ by Newton differences into divisors at most $Y^{4(k-1)}=X^{o(1)}$. Use $1+\lambda(n)P(N(n))$ with Liouville $\lambda$. On multiplication by $\mu$, the correction becomes $\mu^2 P$, whose squarefree local densities on this band equal the centering probabilities for every $q\le Y$. Round independently to zero or two with these means.

## Limits

ARGUED. The sequence depends on $E$. Short intervals use a summatory bound at the ambient upper endpoint, even when their length is one. I did not reprove the CITED analytic inputs or check every uniform rounding estimate.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, untested. Challenge a proposed list of bounded probes by centering on an unobserved band of representation labels. Test the conditional factorization first. Independent Bernoulli densities have no automatic analogue under Gauss constraints.
- Sieve parity problem (2026-12-22). PROVED obstruction for these two specified families of tests only.
