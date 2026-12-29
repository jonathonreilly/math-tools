---
name: Isolating Fourier edges by poles of a closed-loop curvature
does: Synthesize a skew rotation inside a finite block with zero coupling to its exterior.
use_when: Projection destroys commutation with transport and the unwanted edges have rational coefficients.
kind: construction
field: Fluid mechanics
status: proved
checked: CHECKED by Codex on the pole isolation and shear combination. No cascade or PDE remainder estimates certified.
source: https://hexagonmath.org/2612.07496v1 — Closed material loops section and full-lattice Fourier appendix, interpolation lemma · [TeX 02](../work/02.txt) lines 179, 1371
found: 2026-12-27
---

## Statement

PROVED. On the \(2\pi\)-periodic two-torus let \(P\) be the solenoidal projection, \(L_V=V\cdot\nabla\), \(J(x,y)=(-y,x)\). On solenoidal fields form
\(K(V,W)=P L_V(1-P)L_W-P L_W(1-P)L_V\).
For \(p=(0,j),q=(1,-j)\), let \(B_j=K(Jp\cos(p\cdot x),Jq\cos(q\cdot x))-K(Jp\sin(p\cdot x),Jq\sin(q\cdot x))\).
Any real forward coefficients on \(d\) distinct horizontal edges \(k\to k+(1,0)\), \(k=(n,l)\ne0,\ n\ge0\), can be prescribed on \(Jk e^{ik\cdot x}\) by combining \(B_j,\ 1\le j\le4d+4\). Include every boundary edge among the constraints and set it to zero. Reversal and real conjugation determine the other orientations.

## Why it works

Moving the second flow by pushforward under the first makes the material rectangle close exactly. The projected transport retains \(K\) to second order. The phase subtraction removes difference frequencies. Intermediate gradient projection gives the forward coefficient
\[
\frac{j^2}{2((n+1)^2+l^2)}
\left(\frac{(n+1)^2(l+jn)^2}{(n+1)^2+(l-j)^2}
-\frac{n^2(l+j(n+1))^2}{n^2+(l+j)^2}\right)
\]
with second term zero for \(n=0\). CHECKED. At largest active \(n\), the pole \(l+i(n+1)\) has nonzero numerator since \(l+jn=(n+1)(l+in)\). Sharing by a second denominator needs a larger index. Independence survives sampling since the cleared numerator has degree at most \(4d+3\). On normalized axial edges the coefficients at \(n=1,2\) are \((-3/10,-3/10)\) for \(j=1\) and \((-6/5,-30/13)\) for \(j=2\). Weights \(-125/18,65/72\) yield \((1,0)\).

## Limits

Ideal curvature exponentials. Finite loops approximate these. Skew transport alone preserves norm. Neither conditioning nor exterior action is controlled by the interpolation.

## Tried on

- Yang–Mills (2026-12-27) · CHECKED, two bare infinitesimal link translations fail. At the Gauss projection \(PLP=0\) by adjoint averaging, and their bracket is zero or another bare translation. Thus \(K=P[L_1,L_2]P-[PL_1P,PL_2P]=0\). [Loop-dependent coefficients](loop-curvature.md) instead give a nonzero SU(2) bracket and a bounded motion. ARGUED, open. Test the summed conditional losses before attempting a trace bound.
- Navier–Stokes regularity (2026-12-27) · ARGUED, untested. A cascade design would have to close the drift equation and control stretching. Here the drift is prescribed.
