---
name: Exact moment cancellation for nonlinear phase data
does: Gives matching minimax rates for recovering a density from one bounded frequency patch.
use_when: Taylor continuation loses a factorial and a linearized bad example leaves a nonlinear error.
kind: comparison
field: Inverse problems
status: proved
checked: CHECKED cube dimension count, derivative scaling and exact sine cancellation by hand.
source: https://hexagonmath.org/2612.05738v1 §6, patch theorem and matching lenses
found: 2026-12-22
---

## Statement

PROVED. Fix $w>0$, a nonempty bounded open rectangle $Y\subset\mathbb R^2$, closed disk $K$, and a smooth nonnegative density $\kappa_0$ supported in $K$ bounded below by a positive constant on an interior square. Use $\psi_j=\pi^{-1}\log|\cdot|*\kappa_j$. Let $\kappa$ range over smooth nonnegative densities supported in $K$ with $\psi=\psi_0$ outside $K$ and $\|\kappa-\kappa_0\|_{H^s}\le M$, $s,M>0$. Observe on $Y$ the calibrated complex data
$$\frac{w e^{iw|y|^2/2}}{2\pi i}\widehat{e^{iw(|x|^2/2-\psi_0)}(e^{-iw(\psi-\psi_0)}-1)}(wy),$$
with Fourier kernel $e^{-ix\cdot\xi}$. For arbitrary additive $L^2(Y)$ error at most $\delta$, the infimum over reconstructions of worst-case $L^2$ density error is comparable to $(D/\log D)^{-s}$ for large $D=\log(1/\delta)$, with fixed-setup constants.

## Why it works

CHECKED. Put $4n^2$ disjoint scale-$1/n$ smooth copies of one nonzero real bump inside the square. Annihilate all moments of degree below $n$ after multiplication by the known phase. At most $n(n+1)$ real constraints leave a cube-section vertex with at least $4n^2-n(n+1)$ coefficients of modulus one, since a two-sided free direction would contradict extremality. Scale their sum by $\epsilon n^{-s-2}$ to get $q$. Then $\|\Delta q\|_2\asymp\epsilon n^{-s}$ and $\|q\|_{H^{s+2}}=O(\epsilon)$ by scaling and interpolation. Use potentials $\psi_0\pm w^{-1}\arcsin q$. Their density perturbations are half the corresponding Laplacians, uniformly small for small fixed $\epsilon$. Their phase difference after exponentiation is exactly $-2iq$ times the known phase. Taylor's remainder is $O((C/n)^n)$, giving the lower bound by indistinguishability at the data midpoint with $n\asymp D/\log D$.

PROVED upper route. Continue a degree-$N-1$ Taylor polynomial by tensor Legendre expansion to radius $R$, at cost $CN^2((CR)^N\delta+(CR/N)^N)$. Take $N$ a large multiple of $R$ and $R$ a small multiple of $D/\log D$. The $H^{s+2}$ tail in $H^2$ is $O(R^{-s})$. Use the small contrast logarithm in $H^2$ and the common exterior to fix its branch.

## Limits

ARGUED. Neither intensity-only data nor an unknown exterior is covered. I did not check all continuation and Sobolev constants.

## Tried on

- Yang–Mills (2026-12-22). CHECKED by hand. On the upper-bound side, shifting each Wilson boundary exponential to a nonnegative argument makes its Taylor error relative. [The boundary test](../work/2026-12-22/b05/wilson-modes.md) spends at most $1/1000$ of the weighted log budget on omitted modes at a degree growing with coupling and log volume. The retained matrix bound is open. A test using only individual loop traces fails on a positive degree-one comparison kernel. That kernel is outside the Wilson family.
