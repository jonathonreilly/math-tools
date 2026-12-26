---
name: Integrating the passage times of spectral thresholds
does: Turn simultaneous bounds on growth below each spectral cutoff into a sharp integral constraint on the remaining lifetime.
use_when: A divergent increasing quantity has speed bounded by a power of any frequency whose activation threshold has yet to be reached.
kind: bound
field: Nonlinear waves
status: proved
checked: Codex by hand, the modal correction and a second derivation of the clock by integration in the opposite order
source: https://hexagonmath.org/2612.08138v1 §8, A uniform estimate at a real frequency and The continuous clock for a monotone cost
found: 2026-12-26
---

## Statement

PROVED. On $(0,\pi)$ let a smooth Dirichlet Kirchhoff solution on $[0,T)$, $T<\infty$, have normalized sine modes $q_n$, $p_n=q_n'$, $p_n'=-cn^2q_n$, $c=1+\sum n^2q_n^2$. Put
$$
 E_n=p_n^2+n^2q_n^2,\quad E=\sum E_n+(c-1)^2/2,\quad
 M^2=\sum n^2 E_n,\quad U(t)=\int_0^t M^2.
$$
Assume $M$ unbounded, $\sum e^{2r\phi(n)}E_n(0)<\infty$ for $r>0$, and $G$ real nondecreasing on $[x_0,\infty)$, $x_0\ge0$, with $G(N)\le n\phi(n)$ for every sufficiently large real $N$ and every integer $n\ge N$. For each $0<z<4r$ and all sufficiently late $t<T$,
$$
 2\int_{x_0}^{\infty}(zG(v)-U(t))_+\frac{dv}{v^3}\le E(T-t).
$$
In particular, for eventually positive nondecreasing $\phi$ on real frequencies, take $G(v)=v\phi(v)$ on a tail. Divergence of $\int^\infty \phi(v)v^{-2}dv$ rules out the assumed blow-up.

## Why it works

CITED by the paper and rederived there. For a nonzero mode use $D=c^{-1/2}p_n^2+c^{1/2}n^2q_n^2,\ L=\log D,\ x=q_np_n/D,\ \beta=c'/(2c^{3/2})$. Then
$$
 L'=-(\beta x)'+(\beta'-\beta L')x,\quad |x|\le1/(2n),\quad |\beta'-\beta L'|\le M^2 .
$$
CHECKED. Write $K=\sum n^2p_n^2,\ V=\sum n^4q_n^2$. Use $c''=2K-2cV,\ (c')^2\le4(c-1)K$ and $|2cL'|\le|c'|$. In $c^{3/2}(\beta'-\beta L')$ the term subtracted from $K-cV$ lies in $[0,cK]$ since $4(c-1)\le c^2$. This also bounds $|\beta'|$ by $M^2$.

Thus $E_n(t)\le\sqrt{1+2E}\,E_n(0)e^{Q/n}$ with $2Q=|\beta(0)|+|\beta(t)|+U$, $Q\le|\beta(0)|+U$. Bounded $U$ would bound $M$. Splitting at $N=(|\beta(0)|+U)/d$ yields $M^2\le EN^2+\sqrt{1+2E}\,e^d M(0)^2$. Let $t\uparrow T$, then $d\to\infty$. This gives $M=o(U)$ and $Q/U\to1/2$ since $|\beta|\le M$.

Take $z<z'<4r,\ z'/2<d<2r$. While $U\le z'G(N)$, at late times $Q/n\le d\phi(n)$ for every $n\ge N$. The weighted tail with factor $n^2 e^{d\phi(n)}$ is summable by Hölder using the assumed weight and smooth initial moments. Uniformly for large $N$, $U'\le EN^2+C_d\le E'N^2$ with $E'=Ez'/z$.

CHECKED alternative integration. For $B=U(t)$ large, small $v$ contribute zero. Write $(z'G(v)-B)_+=\int_t^T U'(s)\mathbf1_{\{U(s)<z'G(v)\}}ds$. At speed $U'(s)>0$ eligible $v$ satisfy $v\ge\sqrt{U'(s)/E'}$. Their integral of $2v^{-3}$ is at most $E'/U'(s)$. Tonelli gives the bound $E'(T-t)$ with $z'$. Multiply by $z/z'$ and use $B\ge0$. This last argument needs no derivative of $G$.

## Limits

One cutoff at a time with nonuniform starting times does not suffice. The argument is necessary for blow-up and supplies no construction. I did not check the separate sharpness and terminal energy refinements.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct gap implication. A speed ceiling gives a minimum passage time, in the wrong direction for forcing a crossover at a particular size. First test for a monotone scale variable with a lower drift and cutoff-independent thresholds specific to the nonabelian theory.
- Three-dimensional Euler blow-up (2026-12-26) · ARGUED. A candidate shell-transfer scenario could be tested by this clock if one proves a common speed ceiling before each shell activates. Nonlocal interactions that excite high shells early would defeat that premise. No such Euler bound is assumed.
