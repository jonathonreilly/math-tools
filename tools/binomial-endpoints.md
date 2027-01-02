---
name: Two-endpoint reconstruction of a truncated logarithm
does: Replace a central-binomial sum by the derivative of a periodically weighted binomial polynomial.
use_when: A quadratic argument has two interchangeable branches and a root of unity joins the evaluation points.
kind: algebraic
field: Binomial congruences
status: proved
checked: CHECKED the two multiplicities, root-of-unity normalization and cubic differentiation rule by hand. The separate half-cutoff calculation was not audited.
source: https://hexagonmath.org/2612.09697v1 §4, Two endpoint expansions and proof of the periodic harmonic weights theorem
found: 2026-12-29
---

## Statement

PROVED. For prime $p>3$ and $m=2,3$ put $w_2(k)=\cos(\pi(k-p)/2)$, $w_3(k)=1_{k\equiv p\bmod3}$, $D(u)=\sum_{k=1}^{p-1}w_m(k)(-1)^k\binom uk$, $C(u)=\binom{u-1}{p-1}$. Then
$$\frac12\sum_{k=1}^{p-1}\frac{\binom{2k}k}{km^k}
=-m^{1-p}(D'(2p)-C'(2p))
\equiv\sum_{k=1}^{p-1}\frac{w_m(k)}k-H_{p-1}\pmod{p^3}.$$
Here $H_{p-1}$ is the ordinary harmonic number.

## Why it works

Replace $1/m$ by $xy$ with $y=1-x$. The sum agrees with $-\log(1-x)$ modulo $x^p$ by differentiating the generating function. With $P_a(x)=\sum_{j<p}(a)_jx^j/j!$ (rising factors), $\partial_a(y^pP_a(x)+x^pP_a(y))|_{a=p}$ matches at both ends to order $p$. The difference has degree below $2p$, proving equality.

Set $x=-z/(1-z)$. The polynomial $(1-z)^pP_a(x)$ agrees with $(1-z)^{p+a}$ below degree $p$ and vanishes at 1, fixing its last coefficient as $-C(p+a)$. The companion branch reverses powers. At $z=i$ or a primitive cube root, $(1-z)^2=-mz$, and $z^{k-p}+z^{p-k}$ equals $2w_2(k)$ or $3w_3(k)-1$. The constant part sums to zero. This gives the exact derivative formula. Modulo $p^3$ replace $D'(2p)$ by $D'(0)+(2D(2p)-4D(p))/p$, exact on degrees 1 through 3. The paper evaluates the two values by the same filters.

## Limits

The final differentiation uses $p$-integral coefficients and zero constant term. Other evaluation points need their own periodic filter.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. No use apparent for pressure on two tori. Agreement of Taylor expansions at two ends would require a degree bound uniform in volume.
