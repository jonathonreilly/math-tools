---
name: A rational moving cutoff for a central value
does: Semidecides nonvanishing using rational arithmetic and dovetails it with a search for positive witnesses.
use_when: A modular symmetry pairs two exponential tails and only one side needs evaluation.
kind: computation-to-proof
field: Analytic number theory
status: proved
checked: CHECKED both geometric error bounds and the conditional stopping argument by hand.
source: https://hexagonmath.org/2612.05753v1 §3, central value probe and decision procedure
found: 2026-12-22
---

## Statement

PROVED analytic step using CITED theta input. Suppose $N=4C^2$ is a known positive integer, $C>0$, $w=\pm1$, $A(j)$ computable integers with $|A(j)|\le9j^3$ and a real $F$ satisfies for every $x>0$
$$F=\sum_{j\ge1}\frac{A(j)}j(e^{-jx}+w e^{-j\pi^2/(C^2x)}).$$
For $k\ge0$ integral set $m=\lfloor N(k+7)/12\rfloor+1$, $r=m/(m+1)$, and take $J$ large enough that $9m^2r^J/(1-r)<2^{-k}$. Then
$$\left|F-\sum_{j=1}^J A(j)r^{3j}/j\right|\le2^{1-k}.$$
Exclusion of zero at any stage certifies nonvanishing and eventually succeeds if $F\ne0$.

## Why it works

CHECKED. Set $x=3\log(1+1/m)$ only in the proof. Bernoulli's inequality gives $jr^j\le m$, so the first series tail is dominated by a geometric sum. The other exponential base is at most $\exp(-4\pi^2 m/(3N))<2^{-k-7}$ since $\pi^2>9$. For that base $u$, $9\sum j^2u^j=9u(1+u)/(1-u)^3<2^{-k}$. Neither transcendental is needed by the algorithm.

## Limits

CITED. The cutoff device is credited to earlier work. Its use here is to run an exact negative test alongside rational witness enumeration for a positive rational area reduced to squarefree $n$. For $y^2=x^3-n^2 x$ the identification of a nonzero central value with rank zero uses weak BSD. Termination as a decision algorithm is conditional. I did not replay the cited Lean package or audit historical priority.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No dual exponential expansion of the Wilson defect is supplied. Even a perfect fixed-volume enclosure would need a uniform family argument.
- Birch and Swinnerton-Dyer conjecture (2026-12-22). ARGUED, open. Use the unconditional analytic test to certify the nonzero side of examples with matching theta data. The probe cannot certify equality to zero.
