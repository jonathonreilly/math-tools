---
name: Positive convolution for curvature in a zero-free strip
does: Turn variance at one tilt into a real exponential-moment bound over a wider range.
use_when: An even log Laplace transform has a zero-free horizontal strip and a very small second derivative.
kind: concentration
field: Statistical mechanics and harmonic analysis
status: proved
checked: CHECKED by hand here via the Fourier multiplier and the bound on its kernel's logarithmic derivative
source: [Family 271, §5, strip curvature and field removal](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-spherical-magnetization-law-for-the-three-dimensional-quantum-Heisenberg-ferromagnet-October-5-2026/spherical-magnetization.pdf)
found: 2026-12-22
---

## Statement

PROVED. Suppose $F$ holomorphic on $|\Im z|<a_0$, real and even on the real line, $F(0)=0$, $0\le F(x)\le K|x|$ for a finite $K$, and $\Re F(x+iy)\le F(x)$ throughout. For $0<a<a_0$, put $g=F(\cdot)-\Re F(\cdot+ia)$, $h(x)=\frac{\pi}{2a}\operatorname{sech}^2(\pi x/a)$ and $c=2\pi/a$. Then
\[
 F''=(2/a^2)h*h*g,\qquad
 0\le F''(x)\le e^{c|x|}F''(0),\qquad
 F(x)\le F''(0)(e^{c|x|}-1-c|x|)/c^2 .
\]

## Why it works

CHECKED. On a closed substrip, subtract the real part from a local linear-growth upper bound. Harnack along bounded vertical segments and interior estimates give tempered horizontal slices. In compact frequency intervals the harmonic equation with zero normal derivative at zero gives $\widehat g=(1-\cosh(a\xi))\widehat F$. Use the globally smooth multiplier $\xi^2/(\cosh(a\xi)-1)$ with value $2/a^2$ at zero. Substituting $r=e^{2\pi x/a}$ in the transform of $h$ gives the beta integral $(a\xi/2)/\sinh(a\xi/2)$, whose square times $2/a^2$ is just this multiplier. Positivity of $g$ and $|h'|\le ch$ now propagate the curvature. Integrate twice.

## Limits

Strip width controls the exponential cost. A disk near zero does not justify this convolution. Even a two-point law at $\pm M$ has its first zero at $i\pi/(2M)$. The spin paper uses a perpendicular field to get the strip. I did not verify its full comparison of susceptibilities.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, open. For strictly positive paired densities $p,q$ interchanged by an involution, take $X=\frac12\log(p/q)$ under the normalized $\sqrt{pq}$ law. If bounded, $F=\log E e^{zX}$ meets the real hypotheses and $F(1)=-\log\int\sqrt{pq}$. Check strip width and central variance together. Rare, very large $|X|$ can destroy this transfer. See the explicit test in [coverage](../coverage/openai.md).
