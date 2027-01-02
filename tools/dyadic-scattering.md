---
name: Reversible dyadic scattering with two exact redistribution moments
does: Realize the first two uniform energy-sharing moments by a piecewise symplectic deterministic map with a reusable uniform coordinate.
use_when: A local exchange must preserve energy and phase volume exactly while giving a closed moment evolution.
kind: construction
field: Hamiltonian dynamics
status: proved
checked: CHECKED by Codex · derived the parity projection and checked the cancellation of the coarse mesh and the inverse on regular tiles
source: https://hexagonmath.org/2612.09599v1 · The Canonical Lattice Model, dyadic canonical scattering, row lengths and telescoping identity
found: 2026-12-29
---

## Statement

PROVED. For \(x,y>0\) with \(x,y,x+y\) irrational and fixed \(v\in(0,1)\), the following map with \(u\) uniform on \((0,1)\) preserves \(x+y\), has \(E x'=(x+y)/2,\ E(x')^2=(x+y)^2/3\), and returns \(u'\) uniform independently of the output momenta. On regular open tiles it preserves the canonical form when \(x,y\) are momenta with unchanged angles and \(u,v\) a conjugate pair.

For \(r\ge0\), use the tier starting at \(1-2^{-r}\) of length \(w=2^{-r-1}\). Set \(h=2^{\lfloor\log_2(x+y)\rfloor-r-12},\ j=\lfloor x/h\rfloor,\ N=j+\lfloor y/h\rfloor+1\). On indices \(0\le k<N\) center the vector \((-1)^k\) to obtain \(a\), and project \(a\) orthogonally onto polynomials of degree at most two in \(k\) to get \(z\). Partition the tier in increasing \(k\) by lengths
\[
 \ell_{jk}=w/N+(1-2w)(zz^T-az^T-za^T)_{jk}/\|a\|^2 .
\]
Write \(b_{jk}\) for each left endpoint. Inside that cell put \(x'=x+(k-j)h,\ y'=x+y-x',\ u'=(u-b_{jk})/\ell_{jk},\ v'=b_{kj}+\ell_{jk}v\).

## Why it works

CHECKED. Symmetry pairs reverse cells. The inverse swaps the internal coordinates before and after the forward map. Each branch translates momenta and rescales the internal pair reciprocally. Centering gives row sum \(w\). On quadratic data the correction matrix divided by \(\|a\|^2\) acts as \(-aa^T/\|a\|^2\). The parity class of \(j\) is precisely the coarser mesh, so the tier contributes \(w g(h)+(1-2w)(g(h)-g(2h))\) for the uniform grid mean \(g\). The sum through tier \(r\) is \((1-w)g(h)\), converging to the interval average.

## Limits

PROVED. The projection has entries \(-3d/(N^2-1)\) for even \(N\) and \(5(3d^2-N^2+1)/(2N(N^2-4))\) for odd \(N\), \(d=2k+1-N\). Thus \(|z_k|\le5/N\), ample for positive lengths since \(Nw\ge2048\). Ignore null cell boundaries. The conditional law is discrete, despite two exact moments. I did not check the global suspension, invariant-field classification or conductivity limit.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · No direct use. Reproducing two moments of a link update cannot ensure the Wilson Gibbs law or control its transfer spectrum.
