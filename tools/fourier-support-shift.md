---
name: Fourier support by an off-spectrum recurrence
does: Count usable critical points by annihilating a short Fourier expansion on a finite interval.
use_when: A weighted Fourier sequence agrees with exponentials whose bases lie outside the allowed spectrum.
kind: counting
field: Arithmetic geometry
status: proved
checked: Codex checked the endpoint equations, annihilator degree and inverse-pair count.
source: https://hexagonmath.org/2612.07576v1 §3.1, choice of critical points, and §3.3
found: 2026-12-28
---

## Statement

PROVED — Let $p>5$ be prime, $v\in\mathbb Z_p^\times$, $\bar v^2\ne1$. Work in the unramified quadratic extension and let $z$ range over $(p+1)$st roots of unity. Put $g(z)=(1-vz)/(v-z)$. More than $(p-2)/3$ roots have $g(z)^{p+1}\not\equiv1\bmod p^2$. They give more than $(p-2)/6$ distinct nonzero residues
$$\lambda=(v^2-1)/(v(z+z^{-1})-1-v^2)\pmod p.$$
For any positive odd lift of such a slope the two inverse residues are simple critical points of $z^\lambda g(z)$ away from the zeros and poles, and multiplication by $z^\lambda$ preserves the failed power test.

## Why it works

PROVED — Let $D(Z)=(1-vZ)^{p+1}-(v-Z)^{p+1}$. Frobenius inverts the roots, so $b_z=D(z)/p\bmod p$ exists. Its nonzero support $S$ is exactly the desired set. For $c_k=(p+1)^{-1}\sum b_z\bar z^{-k}$ and $w=\bar v$, coefficient extraction gives
$$ k(k-1)c_k=w^k-w^{2-k}\quad(1\le k\le p).$$
Indeed for interior indices $(-1)^k\binom{p+1}k/p\equiv1/[k(k-1)]$. Divide evaluations before reducing. CHECKED — At $1,p$ both sides vanish. The shift polynomial $P(E)=\prod_{z\in S}(E-\bar z^{-1})^3$ kills the left side extended by the Fourier formula. If $3|S|\le p-2$, applying it at 1 and 2 would give $P(w)=P(w^{-1})=w^2P(w)$. But $w$ is outside the norm-one group. The critical equation follows by logarithmic differentiation, and equal traces identify exactly inverse pairs since $\pm1$ fail to enter $S$.

## Limits

The degree cost is three per term because the multiplier is quadratic. Two remaining consecutive equations are essential. Using the resulting shifts to control wild inertia also requires the paper's special-fibre and descent arguments, which I did not verify in full.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use seen. A lower bound on nonvanishing Fourier support is compatible with arbitrarily small amplitudes and gives no uniform upper bound on the partition ratio.
