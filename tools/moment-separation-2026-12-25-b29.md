---
name: Polynomial separation with unknown positive background
does: Decide when two noisy moment sets separate and price the critical degree for a moving spectral edge.
use_when: Two profiles above an edge compete against independent positive backgrounds below it.
kind: comparison
field: Approximation theory
status: proved
checked: CHECKED by Codex for separation, normalization, coefficient cost and the endpoint scaling
source: https://hexagonmath.org/2612.07458v1 §§1, 3–5, 7–8 and https://hexagonmath.org/2612.04169v1 §1 (earlier library entry)
found: 2026-12-28
---

## Statement

PROVED. Fix $0<b,w<1$, $B=1-w$, $0<U<\infty$, $0<\delta<1$, $L=\log(1/\delta)$ and $T(u)=b+u/L^2$. Each hypothesis $i=0,1$ has a given probability $\pi_i$ on $[0,U]$ and an arbitrary positive measure $\nu_i$ on $[0,b]$ of mass at most $B$. Observe moments $0,\ldots,N$ of $\nu_i+wT_\#\pi_i$ with independent deterministic errors at most $\delta$ each. For nonzero real $p=\sum_{j=0}^N a_j x^j$ put
\[
 R_0(p)=\max(0,\max_{[0,b]}p)-\min(0,\min_{[0,b]}p),\quad
 S_\delta=\sup_p\frac{w|\int p(T(u))\,d(\pi_1-\pi_0)|}{B R_0(p)+2\delta\sum_j|a_j|}.
\]
The sets of possible records are disjoint iff $S_\delta>1$.

PROVED refinement. In the unit disk cut along $[0,b]$, solve for the harmonic function $H$ with zero data on both slit banks and one on the circle. Set $K_b=\max_{|z|=1}\partial_rH(z)$ and $c_b=\lim_{h\downarrow0}H(b+h)/\sqrt h$. Uniformly for all profiles and $N\ge\lfloor K_b L\rfloor$ as $L\to\infty$,
\[
 S_\delta=S_*+O_{b,w,U}(\log L/L),\qquad
 S_*=\frac{w}{2B}\sup_Q\left|\int Q(c_b\sqrt u)\,d(\pi_1-\pi_0)\right|.
\]
Take even entire $Q$, real on the real line with $|Q(x+iy)|\le e^{|x|}$. The supremum of the absolute error over profiles has this order on both sides. For atoms at 0 and $u_*=(\operatorname{arcosh}(1+2B/w)/c_b)^2\le U$, $S_*=1$ and records eventually overlap, even for arbitrarily many moments.

## Why it works

CHECKED. Separate the compact convex moment sets by a linear functional. A background can be absent or concentrate at a single extremum, which explains both zeros in $R_0$. The errors of the two records can oppose one another. Centering $p$ at the midpoint of its extended range costs nothing in the signal and gives slit norm at most $R_0/2$.

PROVED route. Map the slit disk to an annulus with inner radius $\rho$, gap on the positive radius, and set $t=\log(\phi/\rho)$, $\ell=\log(1/\rho)$. Reflection makes the modes even. Truncate near $(L+C\log L)/\ell$, normalize on the imaginary axis and rescale to type one. The tip expansion $t(b+s)=\ell c_b\sqrt s+O(s^{3/2})$ gives the argument of $Q$. In reverse, reduce type slightly, damp by a squared sinc on the imaginary axis and periodize. Interpolate the descended function using quantiles of the potential equal to $H$ inside and $1+K_b\log|z|$ outside. Its circle density $(K_b-\partial_rH)/(2\pi)$ is nonnegative even at the critical degree. Shift circle nodes just inside to control interpolation. CHECKED the noise charge of a degree $d=O(L)$ construction is at most $2e^{-L}\sqrt{d+1}\max_{|z|=1}|p|$ by Parseval. Padding zeros costs nothing. Replacing $L$ by $L'=\min(L,N/K_b)$ requires changing $u$ to $u(L'/L)^2$ to keep the signal fixed.

## Limits

I did not audit the uniform interpolation remainders or the intermediate degree law. No uniformity as $b$ tends to one or $w$ to zero. Fixed background mass changes the range penalty to the ordinary oscillation. Correlated errors require the support function of their difference set. A limiting value close to one needs a finite certificate or explicit masking construction.

## Tried on

- Yang–Mills (2026-12-28) — CHECKED as an error test, open for spectra. Use $x=e^{-\tau E}$ with fixed physical $\tau$ for a positive transfer measure. For interval Gram data charge each coefficient its actual uncertainty. If a candidate polynomial fails the strict inequality it cannot certify separation by that contrast. If its expected signal presumes a uniform overlap $w$ with every slow state, first exhibit that overlap. A single measured vector can be orthogonal to the entire slow sector. The moving-edge result cannot be invoked at one lattice tick as $b\uparrow1$.
