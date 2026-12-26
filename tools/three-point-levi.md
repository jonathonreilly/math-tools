---
name: Three-point localization by the depth of a plurisubharmonic solution
does: Bound a full real Hessian inside the domain from a gradient bound, a positive determinant floor and Dini data.
use_when: Convex sections are unavailable and the equation controls only the complex Hessian.
kind: bound
field: Complex nonlinear elliptic PDE
status: proved
checked: Codex checked the depth bound, penalty size, directional recovery and final logarithmic margin
source: https://arxiv.org/pdf/2612.40295v1 Theorem 1.1 pp. 1–2, §§2–4 and Appendix A
found: 2026-12-26
---

## Statement

PROVED · On a bounded domain \(\Omega\subset\mathbb C^n,\ n\ge2\), let \(u\in C^2(\Omega)\cap C(\overline\Omega)\) be strictly plurisubharmonic, zero on the boundary, with real gradient \(|Du|\le M\) and \(\det(u_{j\bar k})=f\ge\lambda>0\). Suppose \(g=\log f\) satisfies \(|g(z)-g(w)|\le\delta(|z-w|)\) whenever the segment lies in the domain and has length at most one, with continuous nondecreasing \(\delta(0)=0,\ I=\int_0^1\delta(t)dt/t<\infty\). For \(C=C(n,\lambda,M,I)\),
\[
 |D^2u(z)|\le C\exp((C/|u(z)|)^{n-1}),\qquad
 |u(z)|\ge\lambda^{1/n}\operatorname{dist}(z,\partial\Omega)^2.
\]

## Why it works

Normalize by \(M\), adjusting the determinant floor. With \(h=-u(z)>0,\ z_+=z+s\nu,\ z_-=z-t\nu\) for a real unit direction, \(d=s+t,\ \theta=st/d^2\), maximize
\((tu(z_+)+su(z_-))/d-u(z)-P\) over \(0<d\le\min(s_0,h/2)\), \(s,t\ge0\), extending by zero at degeneracy. Here \(s_0=e^{-256I}/2\) and \(P=4s_0\theta e^{K(s_0)-K(r)-\phi}\), with \(K(r)=64\int_0^{2r}(1/q-1/(2r))\delta(q)dq,\ r=s_0(4\theta)^{1/4}e^{-\phi/2}\).
Set \(\ell=\log(s_0/d)\). Solve
\[
 \phi+N(\phi,h)=2\ell,\qquad
 N(v,h)=v-\int_0^v(1-(1+v-q)^{-2})\min(1,hq^{1/(n-1)}/\Lambda)\,dq.
\]
PROVED · For sufficiently large \(\Lambda\), \(\ell\le\phi\le2\ell\), \(2\ell-\phi\le1+(\Lambda/h)^{n-1}/n\), and \(\phi-\ell\le\log2\) at \(d=h/2\). CHECKED · These give quadratic cost at fixed depth and at least \(2\theta d\) on the two outer boundaries, enough by the gradient bound.

PROVED · At a positive interior maximum, endpoint variations bound the Levi forms from above. Shifting variations in the chord direction permits the quotient determinant inequality of Appendix A. A stronger bound on the chord direction restores the missing factor. CHECKED · In (3.25)–(3.27) the gain \(rK'/16+\theta N_v/4\) loses at most \(5\theta N_v/32\). This beats \(2\delta(r)\) strictly since \(N_v>0\). Direct subdivision of the longer segment costs at most \((1+st/(dr))\delta(r)\le2\delta(r)\), a contradiction.

With \(s=t\) Taylor expansion now bounds every real second derivative above. Positivity of the sum in directions \(\nu,i\nu\) supplies the lower bound. Subharmonicity of \(u(w)-\lambda^{1/n}|w-z|^2\) and ball averages give the depth estimate.

## Limits

I did not rederive all the mixed second variations or the parameter choice in Lemma 2.2. Dropping the gradient bound is unsupported. See also the separate Dini and quotient determinant entries.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No direct use. A finite-volume effective action has no established plurisubharmonic Dirichlet problem of this kind. Even in a possible model test the dimension dependence first. Here the exponent itself grows with the dimension.
