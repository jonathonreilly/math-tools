---
name: A volume-independent tail for one ferromagnetic bond
does: Control a selected bond at low temperature by a single spherical integral without a degree or volume factor.
use_when: The unperturbed auxiliary field is a rotationally invariant ferromagnet and the perturbation has small support.
kind: concentration
field: Classical spin systems
status: claimed
checked: CHECKED by Codex by hand using sphere moments, folding and a monotone covariance bound
source: https://arxiv.org/pdf/2612.40690 §3.1 for the exterior comparison question only. Local proof here for the integrated seam in joint-cycle-cost, not a result of the paper.
found: 2026-12-26
---

## Statement

**CHECKED · Local synthesis.** On any finite loopless graph with independent uniform spins $g_v\in S^{n-1}$, $n\ge2$, tilt by $\exp(\sum_{ij} J_{ij}g_i\cdot g_j)$ with finite $J_{ij}\ge0$, no external fields. On one edge of strength $\beta\ge1$ set $s=g_i\cdot g_j$, $h=1-s$, $\alpha=(n-3)/2$. For $0\le t<1$,
$$
E e^{t\beta h}\le
2\,\frac{\int_0^1 e^{-(1-t)\beta(1-x)}(1-x^2)^\alpha dx}
{\int_0^1 e^{-\beta(1-x)}(1-x^2)^\alpha dx}
\le \frac{2^{1+|\alpha|}e\,\Gamma(\alpha+2)}{(1-t)^{\alpha+1}} .
$$
For any $m\ge1$ selected edges of this strength the same constant bounds $E\exp((t\beta/m)\sum_{e=1}^m h_e)$. It also holds conditional on a single spin direction, for the rotation-equivariant version of the conditional law.

## Why it works

**CHECKED.** Remove the bond and integrate all vertices except its two ends. The remaining factor is $G(s)=\sum_{k\ge0}c_ks^k$, $c_k\ge0$. Indeed expand the other exponentials and pair coordinate indices at every integrated vertex. Odd moments vanish. The moment of order $2p$ is the sum of all Kronecker pairings divided by $n(n+2)\cdots(n+2p-2)$, by separating radius and direction of a standard Gaussian. Every closed chain of indices gives $n$, and open chains give $1$ or $s$. Finite-graph Taylor expansion is absolutely integrable, and the nonnegative coefficient sum is finite by setting both endpoints equal.

The density of $s$ is proportional to $(1-s^2)^\alpha e^{\beta s}G(s)$. In the tilted numerator fold the negative half onto the positive half, using $0<G(-x)\le G(x)$ and $t<1$. In the denominator keep just the positive half. On $[0,1]$ the increasing $G$ has nonpositive covariance with the decreasing test $e^{t\beta(1-x)}$ under the single-bond density there. This follows by multiplying the two differences at independent samples. Cancel $G$ to get the first bound. Put $u=1-x$, bound $(2-u)^\alpha$ between its endpoint values, integrate the denominator to $1/\beta$ and the numerator to infinity. Convexity bounds the exponential of the average by the average of the exponentials. Joint rotation fixes all dot products and makes one spin uniform independently of them.

## Limits

**ARGUED.** The positivity of the power series is used on the positive half only. Twisted bonds and fields can invalidate it. The multibond bound pays for the number of tested edges in the exponent. No control of long-distance order follows.

## Tried on

- Yang–Mills (2026-12-26) **CHECKED · Worked for the untwisted seam.** With identity boundary links the SU(2) seam spins have this O(4) law. The estimate controls the Taylor error on two marked loops uniformly over the rest of the lattice, as in [joint-cycle-cost](joint-cycle-cost.md). ARGUED · For a general background test the sign of the endpoint coefficients after deleting one bond. A frustrated parallel path can give an exponential decreasing in $s$, which defeats this proof. Open for typical Wilson backgrounds.
