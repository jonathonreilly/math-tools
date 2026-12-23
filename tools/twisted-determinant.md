---
name: Uniform twisted determinant limit
does: Converts an exact interchange of lattice periods into inversion of an infinite product even at a zero mode.
use_when: A bulk term cancels by volume but a twist-dependent boundary term may survive.
kind: comparison
field: Modular forms and lattice spectral theory
status: proved
checked: CHECKED by Codex, row factor, boundary coefficient and zero-mode test by hand
source: https://arxiv.org/pdf/2612.32683v1#page=9 (§§3.3, 4 and 5, pp. 7–13, Proposition 5.2)
found: 2026-12-22
---

## Statement

PROVED. For $a,b\in[0,1]$, $X=e^{2\pi ia},Y=e^{2\pi ib}$ let
$$D=\prod_{u^N=X,\,v^M=Y}(4-u-u^{-1}-v-v^{-1}),\quad f(x)=2\,{\rm asinh}(\sin\pi x),\quad I=\int_0^1 f.$$
As positive integers $N,M\to\infty$, $M/N\to t>0$, uniformly on the twist square, with $q=e^{-2\pi t}$,
$$e^{-NMI}D\to K_t(a,b)=q^{a^2-a+1/6}\left|\prod_{j\ge0}(1-Yq^{j+a})(1-Y^{-1}q^{j+1-a})\right|^2=K_{1/t}(b,a).$$

## Why it works

CHECKED. Put $s=f((j+a)/N)$. Multiplication over $v$ of $e^s(1-ve^{-s})(1-v^{-1}e^{-s})$ gives $e^{Ms}|1-Ye^{-Ms}|^2$. The endpoint derivative jump $-4\pi$ gives the shifted Euler–Maclaurin term $-2\pi B_2(a)/N$ before multiplication by $M$. The two ends supply the products. Since $f(x)\gtrsim\min(x,1-x)$, omitted middle factors differ from one by a summable geometric tail from either end. Exchange the coordinates before taking limits.

PROVED. Averaging over $b$ diagonalizes the Laurent square. Integrating $a$ joins consecutive intervals of a Gaussian integral. This extracts the series transformation from the finite symmetry.

## Limits

Absolute convergence here gives no relative or log bound at the trivial twist. I did not check the later vector-valued reciprocity argument.

## Tried on

- Yang–Mills (2026-12-22) — CHECKED, failed as a bulk-only argument. At $(1/2,0)$ the limit is positive by the summable tail, while at $(0,0)$ it vanishes. ARGUED, use as a free-field control for any proposed cancellation of all finite-size terms. No interacting four-dimensional estimate follows.
