---
name: Newton edge divisibility for Hamiltonians
does: A support bound on a Poisson bracket removes degrees from a tangent space.
use_when: The ordinary leading monomial leaves a free integer exponent and an edge has split factors.
kind: bound
field: Affine algebraic geometry
status: proved
checked: Weighted Euler identity, degree squeeze and factor count by Codex (hand check)
source: https://hexagonmath.org/2612.05788v1 §3, Proposition 3.3, pp. 11–12
found: 2026-12-22
---

## Statement

PROVED in the paper's setting. CHECKED in the following isolated form. Work in $K[x,y]$ over an algebraically closed field of characteristic zero. For integral weights $(r,s)$ write $v$ for maximum weight, $v(0)=-\infty$, and $P_*$ for the corresponding initial form. Suppose
$\deg P=\deg P_*=hg,\ v(P)=g w$ with $h,g,w$ positive integers. Factor $P_*=c\prod f_i^{m_i}$ into distinct irreducibles and set $L=g/\gcd(g,m_1,\ldots,m_t)$.
If $\deg K_0=hk,\ v(K_0)\ge kw>r+s$ and
$v(P_x(K_0)_y-P_y(K_0)_x)\le gw$, then
$$v(K_0)=kw,\qquad (K_0)_*^g\in K^\times P_*^k,\qquad L\mid k.$$
Thus a filtered family with at most one parameter per leading degree $hk$, $1\le k\le 2g$, satisfying the bracket and lower weight bounds at each degree, has dimension at most the count of $k$ with $kw\le r+s$ or $L\mid k$.

## Why it works

CHECKED. A nonzero initial bracket would exceed $gw$. Contract proportional gradients with $(rx,sy)$ to obtain $gw\,d\log (K_0)_*=v(K_0)d\log P_*$. The quotient of powers is constant. Ordinary degrees give $hg\,v(K_0)\le hk\,gw$, forcing equality. Factor multiplicities give $g\mid km_i$ for every $i$.

PROVED application. In determinant-one moving affine coordinates the velocity is trace free, hence Hamiltonian with potential of degree at most two. Add that potential before differentiating the coefficients. This preserves leading degrees above two and keeps the derivative inside the support of $P$.

## Limits

The count needs injectivity into the filtered space and one-dimensional graded pieces (CITED from earlier work there). It gives no saving if $L=1$. I did not check every exceptional stratum in the global dimension induction.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. A lattice character expansion has no such two-variable Hamiltonian degree filtration.
- Plane Jacobian conjecture (2026-12-22) — ARGUED, open. Intersect divisibilities from successive edges only after checking that the same leading exponent survives both coordinate changes.
