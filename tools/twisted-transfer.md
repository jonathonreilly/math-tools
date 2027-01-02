---
name: Detecting the leading decay rate with a reversal twist
does: Identify the largest nonconstant eigenvalue in an odd sector and recover its powers with width-independent trace bounds.
use_when: A positive transfer operator has an order-reversing symmetry and a fixed-aspect comparison.
kind: decay-and-gaps
field: Statistical mechanics and spectral theory
status: proved
checked: CHECKED the projection, eigenvalue bounds, constants and trace comparison by hand. Critical correlation inputs are cited.
source: https://hexagonmath.org/2612.09449v1 Hübner, §4.1, Lemmas 6–7 and (9), pp. 5–6
found: 2026-12-29
---

## Statement

PROVED for the Ising transfer chain. CHECKED abstraction. On a finite poset with a least and a greatest element let $P$ be a reversible Markov matrix with full-support stationary law $\pi$, positive semidefinite in $L^2(\pi)$ and preserving increasing functions. Suppose it commutes with an order-reversing involution $R$ preserving $\pi$. For an integer $W\ge1$ assume
$$
 0<a\le P^W(x,y)/\pi(y)\le C,\qquad
 |\langle u,P^m v\rangle_\pi|\ge b>0
$$
for odd functions $u,v$ of norm at most one, integer $m\ge cW$ and $c>0$. Write $\rho$ for the largest eigenvalue on odd functions. Then $\rho$ is the largest nonconstant eigenvalue and $b^{1/c}\le\rho^W\le1-a$. For integers $N\ge W$,
$$
 \frac{2\rho^N}{C}\le1-\frac{\operatorname{Tr}(RP^N)}{\operatorname{Tr}P^N}
 \le 2C b^{-1/c}\rho^N.
$$

## Why it works

CHECKED. Minorization by $a\pi$ makes the stationary eigenvalue simple and bounds the other $W$th powers by $1-a$. The diagonal upper bound gives $\operatorname{Tr}P^W\le C$. The odd correlation gives $b\le\rho^m$. Indicators of principal upper sets span by triangularity, so some centered indicator projects nontrivially to the leading nonconstant eigenspace. Divide its successive images under $P$ by powers of that eigenvalue. Positivity of the spectrum gives an increasing nonconstant limit $g$. The function $g-Rg$ is odd and nonzero because $R$ exchanges the two extrema. This argument allows multiplicity.

The twist subtracts the odd trace twice. Bound that trace between $\rho^N$ and $\rho^{N-W}\operatorname{Tr}P^W$ and the total trace between one and $C$. PROVED in the application, the Perron transform makes the layer transfer a chain. Conditioning correlated spin sums on their nearest layers supplies the odd tests, and patch comparison supplies minorization. CITED critical Ising inputs enter both steps.

## Limits

A twist sees only its symmetry sector unless an argument identifies the actual leading mode. An indefinite spectrum can spoil both projection and trace bounds. A rate of order $1/W$ here is a finite-width critical effect.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, diagnostic only. Compare center-charged and neutral transfer levels first. A slower neutral excitation would be invisible to a center twist and invalidates this identification for the full trace. The monotone eigenfunction argument is unavailable for general Wilson slices.
