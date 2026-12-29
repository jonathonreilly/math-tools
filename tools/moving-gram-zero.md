---
name: Removing a moving zero from a compressed determinant
does: Factor an indefinite Gram determinant into a positive one and one evaluation of a tail residual.
use_when: A sign-changing spectral multiplier has a moving simple zero in the polynomial variable.
kind: algebraic
field: Spectral theory
status: proved
checked: CHECKED by Codex. Verified by polynomial division and independently by orthogonality of the numerator polynomial.
source: https://hexagonmath.org/2612.09662v1 §3, removal of zeros and two exact identities.
found: 2026-12-28
---

## Statement

PROVED in the generalized Hilbert model. CHECKED abstract form. Let $\mu$ be a finite positive measure on $[0,\infty)$ with all moments and infinite support. Take $0<b\le h\le B<\infty$, $c>0$, $z\ge0$, $E(y)=1/(y+c^2)$, $\Delta=z+c^2$. Let $P$ project in $L^2(\mu)$ onto polynomials of degree $<n$, $Q=1-P$, $\Pi$ the same polynomial projection for $h\,d\mu$. Then on $\operatorname{ran}P$,
\[
\frac{\det\!\big(P[h(y)(y-z)E(y)]P\big)}{\det(PhP)}
=1-\Delta(\Pi E)(z),\qquad
h(E-\Pi E)=(Qh^{-1}Q|_{\operatorname{ran}Q})^{-1}QE .
\]

## Why it works

CHECKED. Change Gram metric to $h\,d\mu$. Divide $(y-z)q=(y+c^2)Uq-\Delta q(-c^2)$, so $U$ is unit triangular and $(Uq)(z)=q(-c^2)$. After $U$ only a rank-one perturbation remains. Weighted orthogonality puts $h(E-\Pi E)$ in the tail. Applying $Qh^{-1}$ gives the second formula with inverse norm at most $B$. Independently $1-(y+c^2)\Pi E$ is orthogonal to lower degrees under $hE\,d\mu$ and equals one at $-c^2$. Its zeros are precisely the generalized eigenvalues of compressed multiplication by $y$ in that metric.

## Limits

PROVED application. With $y=x^2$, $z=a^2$, $c=1/2$ remove the zeros of $1-\cosh(\pi a)/\cosh(\pi x)$ this way, retaining a positive smooth $h$ even as $a\to0$. CHECKED the limiting value $h(0)=\pi^2/8$ at $a=0$. Evaluation at a moving point is not bounded by an ordinary $L^2$ error alone. I did not verify the uniform tail estimates or the quantization expansion.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, open as a test of a proposed one-mode approximation only. A scalar spectral measure can miss orthogonal excitations. Kill by adding a second identical invisible sector and checking that the residual stays fixed while the trace doubles. No Wilson determinant representation supplied.
