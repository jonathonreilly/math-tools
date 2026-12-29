---
name: Near orthogonality of cubic characters after deleting the common modulus
does: Control the squared off-diagonal row of a smooth cubic character Gram matrix through a dual sieve.
use_when: The full large sieve is at equality and many distinct rows would have to correlate with one short polynomial.
kind: bound
field: Analytic number theory
status: proved
checked: CHECKED by Codex for the common factor, dual length, no zero mode and all three resulting powers.
source: https://github.com/openai/math/blob/25d68c071b/preprints/An-unconditional-first-moment-for-cubic-Gauss-sums-September-25-2026/paper.pdf §3, off-diagonal Gram lemma, §2, extensions of the cubic large sieve
found: 2026-12-26
---

## Statement

**PROVED.** Work in $\mathcal O=\mathbb Z[e^{2\pi i/3}]$ with $Nn=|n|^2$. Use only primary elements (congruent to $1$ modulo $3$) in the following sums. For primary squarefree $p$ write $\chi_p(n)$ for the cubic symbol, the product of the cubic residue characters at its primes, extended by zero at nonunits. Fix $P,Z\ge1$ and a smooth compactly supported $W:(0,\infty)\to\mathbb C$. For each such $p$ with $Np\asymp P$,
$$\sum_{\substack{Np'\asymp P,\ p'\ {\rm squarefree}\\p'\ne p}}
\left|\sum_n W(Nn/Z)\chi_p(n)\overline{\chi_{p'}(n)}\right|^2
\ll_{\epsilon,W}(PZ)^\epsilon\bigl(ZP+P^2 Z^{1/3}\bigr).$$
Dyadic support ratios are fixed. The outer set may be thinned.

## Why it works

**CHECKED.** Put $k=(p,p')$, $p=ka,p'=kb,K=Nk$. The common character leaves just $(n,k)=1$. Expand that restriction over $m\mid k$, $M=Nm$. On writing $n=mx$ the primitive character on $x$ has modulus $ab$ and is nonprincipal because $p'\ne p$. Poisson on the primary coset therefore has zero constant term. The amplitude is of size $ZK/(MP)$ and the frequency norm scale is $J=P^2M/(K^2 Z)$ by the primitive Gauss magnitude.

**PROVED.** Radiality makes the transform depend on the varying $b$ through its norm. Separate this dependence by Mellin inversion. Row scalars leave frequency coefficients common to all $b$ times $\chi_b(h)$, after splitting off units and the prime above three. Apply the CITED cubic large sieve with unrestricted inner integers as extended in §2. On a dyad of norm $H$ this costs, apart from small power losses,
$$\left(\frac{ZK}{MP}\right)^2 H\left(P/K+H+(PH/K)^{2/3}\right)(1+H/J)^{-A}$$
for arbitrarily large fixed $A$. To remove inner squarefreeness factor $h=s t^2 c^3$ with $s,t$ squarefree coprime. Fix $t,c$, apply the squarefree sieve to $s$, and sum norms by the triangle inequality. For norm scales $S,V,C$ the prefactor $(VC)^2S$ is at most the full length $SV^2C^3$.

**CHECKED.** Dyadic summation replaces the positive powers of $H$ by those of $J$, even for $J<1$. The three terms become $ZP/(MK)$, $P^2/K^2$, $P^2 Z^{1/3}/(K^2 M^{1/3})$. Divisor losses absorb the choices of $k,m$.

## Limits

The diagonal could cost $Z^2$. A nonradial transform can couple row and frequency angles. I did not reconstruct the full Poisson and Mellin uniformity argument or the imported sieve.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Distinct spin labels do not imply a primitive quotient after removing a common representation. Check whether the tensor product still contains a trivial representation.
- Power-residue large sieve (2026-12-26) — ARGUED, untested beyond cubic characters. Inspect the dual transform before hoping to improve the endpoint.
