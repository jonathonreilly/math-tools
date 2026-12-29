---
name: Odd Fourier witness from scaled Hankel moments
does: Turn every bounded-degree rate residual into the same strictly positive scalar times total activity.
use_when: A small thermal parameter makes direct moment elimination nearly singular.
kind: bound
field: Fermion chains
status: proved
checked: CHECKED by Codex on alias control, row scaling, and the first two constants. Higher-order Padé remainder and interacting continuation not independently proved.
source: https://hexagonmath.org/2612.07511v1 — Section on the finite-range positive charge, constructive charge theorem and scaled Hankel lemma · [TeX 17](../work/17.txt) lines 212, 235
found: 2026-12-27
---

## Statement

PROVED. Fix integer \(r\ge1\), \(D=r-1\), \(m=\lfloor D/2\rfloor\), \(\ell_j=2D+1-2(m-j)\) for \(0\le j\le m\). Write brackets for the uniform mean on the \(N\)th roots, \(N\ge4r\) even, \(T=\tanh(b\cos k)\), \(f=(1+T)/2\). Uniformly for sufficiently small \(b>0\) depending on \(r\), solve
\[
 h=\sum a_j\cos(\ell_j k),\quad a_m=(-1)^{D+1},\quad
 \langle hT\cos(2dk)\rangle=0\quad(1\le d\le m).
\]
For any trigonometric polynomials \(P,Q\) of degree \(\le D\),
\[
\langle h[(1-f)P-fQ]\rangle=\delta\langle P+Q\rangle,\quad
\delta=-\langle hT\rangle/2=\frac{(D!)^2 b^{2D+1}}{4(2D)!(2D+1)!}(1+O_r(b^2)).
\]
Also \(\sum |a_j|=1+O_r(b^2)\). Apply to the rates in [graded-flux](graded-flux.md).

## Why it works

CHECKED. Reflection and half-period translation remove the other moments. Write \(a_j=b^{\ell_m-\ell_j}x_j\), divide row \(d\) by \(b^{\ell_m-2d}\), and reverse rows. No leading frequency exceeds \(2\ell_m<N\). Removing signs and powers of four gives a Hankel matrix of absolute odd Taylor coefficients of tanh, shifted by \(D\bmod 2\). CITED partial fractions represent them as \(2\sum_{q\ge0}[\pi(q+1/2)]^{-2(n+1)}\), strictly positive as a moment form by infinite support. The paper evaluates \(\delta\) on normalized diagonal Padé numerator and denominator for \(e^{2b\cos k}\). For \(r=1,2\) direct expansion gives \(b/4,b^3/48\) at leading order.

## Limits

Fixed range. The margin deteriorates rapidly with range. Odd or undersized grids can alias. A positive rate sum is needed for a strict sign.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED, untested. Seek a dual combination of Wilson-loop tests annihilating all local counterterms, then check the scaled leading matrix for degeneracy and its residual for an abelian counterpart. A margin vanishing with the number of spins retained would defeat this use.
