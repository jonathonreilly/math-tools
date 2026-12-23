---
name: Mixed-norm summation along a curved strip
does: Sums critical extension estimates across arbitrarily many shells without a logarithmic loss.
use_when: The transverse oscillation and tangential curvature yield adjustable exponents with opposite scale costs.
kind: multiscale
field: Fourier restriction
status: proved
checked: CHECKED mixed exponent arithmetic and two-shell summation by hand.
source: https://hexagonmath.org/2612.05755v1 §3.1, curved strip proposition
found: 2026-12-22
---

## Statement

PROVED. Let $I$ be a compact interval, $b>0$, $n\ge3$ integral, $A$ smooth with $|A''|\ge c_0>0$ on $I$. On $D=\{u\in I,\ |y-A(u)|\le b\}$ take smooth real $P$ with $\partial_y^{n-1}P(u,A(u))=0$ and $|\partial_y^nP|\ge c_1>0$. Then
$$\left\|\int_D e^{i(xu+zy+tP(u,y))}f(u,y)\,du\,dy\right\|_{L^{2n}(\mathbb R^3)}\le C\|f\|_2$$
with $C$ depending only on $n,c_0,c_1$ and an upper bound for $|I|$.

## Why it works

PROVED. On shells $\delta/2<|v|\le\delta$ for $v=y-A(u)$ and $\delta=b2^{-j}$, the derivative of order $n-1$ has magnitude at least $c_1\delta/2$. Van der Corput, a $TT^*$ argument and fractional integration give $\delta^{-1/q}$ in $L_t^qL_z^r L_u^2$ for the transverse integral. Reproduce its $z$ frequency support by convolution with $\delta\eta(\delta z)$ before applying the planar curved extension estimate with the phase $zA(u)$ left inside. Taking the supremum of the convolution kernel pays $\delta$ in the $r$th power. Thus the shell $F_\delta$ costs $\delta^{1/r-1/q}$ in $L_t^qL_z^rL_x^s$ for $2/q=(1-2/r)/(n-1)$, $2/r+1/s\le1/2$, and finite exponents above two.

CHECKED. With $\alpha=1/(2n)$ choose $0<\epsilon<\min(\alpha/2,1/4-\alpha)$. Use reciprocal triples $(1/q,1/r,1/s)=(\alpha\mp\epsilon/(n-1),\alpha\pm\epsilon,\alpha\mp2\epsilon)$. Both meet the constraints even at $n=3$. On $\delta\le\Delta$ choose the upper signs for the smaller shell. Hölder gives the product in $L^n$ with gain $(\delta/\Delta)^{n\epsilon/(n-1)}$. Sum the square by discrete Young against the squared shell masses, then apply Fatou.

## Limits

ARGUED. The summation costs the square root of the geometric kernel's $\ell^1$ norm. No such exponent pair for $n=2$ in this argument. I did not audit the entire finite-type reduction or all CITED oscillatory inputs.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open. If a signed seam amplitude admits opposite scale powers in dual norms, pair the finer scale with the decaying estimate. Check adjacent shells for a uniform square budget first. See [inequality (7)](../work/2026-12-22/b05/trace-test.md) and its failure mode.
- Fourier restriction conjecture (2026-12-22). ARGUED, open beyond this setting. Try only where both mixed exponent perturbations remain admissible.
