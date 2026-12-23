---
name: Dipole testing on a dense subset
does: A dual form estimate on neutral charges forces oscillation energy on a partially observed torus.
use_when: A large active set has unknown geometry and individual probes may vanish on it.
kind: comparison
field: Spectral theory and transport
status: proved
checked: Dual test, translated path constant and three-site count by Codex (hand check)
source: https://hexagonmath.org/2612.05808v2 §§10–11, (10.1) and Proposition 10, pp. 25–26
found: 2026-12-22
---

## Statement

PROVED, deterministic part. On a periodic grid of $N$ sites with unnormalized nearest-neighbor Laplacian $\Lambda\ge0$ and counting measure, let $|U|\ge N/2$. Let $D$ be a nonnegative quadratic form on real functions on $U$. Suppose for every zero-sum $y$ supported there, extended by zero, with $\Lambda^+$ the inverse on mean-zero functions,
$$\sup_f(2\langle y,f\rangle-D(f))\le L(\|y\|^2+b\langle y,\Lambda^+y\rangle),\quad L,b>0.$$
If an integer displacement $w$ satisfies $4b|w|_1^2\le4$ before reducing modulo the periods and a torus character $\chi$ has $\chi(w)=i$, then
$$D(\Re\chi|_U)+D(\Im\chi|_U)\ge N/(48L).$$

## Why it works

CHECKED. For $z=w,2w$ let $h(x)=1_U(x)1_U(x+z)(f(x)-f(x+z))$, $Q_z=\sum h^2$, $y(x)=h(x)-h(x-z)$. Then $\langle y,f\rangle=Q_z$, $\|y\|^2\le4Q_z$ and translated path telescoping gives $\langle y,\Lambda^+y\rangle\le |z|_1^2Q_z$. Test at $8Lf$ to get $Q_z\le8LD(f)$. In every triple $x,x+w,x+2w$ the occupancy is at most one plus the number of occupied pairs. Summing gives $3|U|-N\le2C_w+C_{2w}$ for oriented pair counts $C_z$. The two character components have combined squared differences 2 and 4. Hence $N/2\le(1+1/4)8L\sum D$, even slightly stronger than stated.

## Limits

The inverse comparison is the difficult hypothesis. This tests two modes only. I did not check the entire disorder-dependent comparison or the transport limit.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. Open as an obstruction test. For a proposed neutral boundary inverse bound try a wavelength-four color-singlet wave and its translate. A too-small wave energy falsifies the bound. This alone cannot establish a lower bound over all transfer modes.
