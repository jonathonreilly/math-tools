---
name: Reduced tangent coordinates for lozenge shapes
does: Builds compatible slope and intercept derivatives from projective tangent coefficients.
use_when: Harmonic slopes are explicit but matching critical points of a third harmonic function is difficult.
kind: construction
field: Random tilings
status: proved
checked: Codex differentiated both arguments and checked the common multiplier locally
source: https://arxiv.org/pdf/2612.37341 §3 pp. 7–9 equations (11)–(18)
found: 2026-12-29
---

## Statement

PROVED · local form. Take real polynomials \(A,B,C\) in the complex parameter \(u\) on a simply connected open set where \(A,B,A+B\) never vanish, with \(\gamma=A/B\) nonconstant. Use continuous arguments
\(s=\arg(1/(1+\gamma))/\pi,\quad t=-\arg(\gamma/(1+\gamma))/\pi\).
Set
\[
L=\frac{i}{2\pi(A+B)}(A'/A-B'/B),\qquad
c=2\operatorname{Re}\int CL\,du+c_0
\]
with real \(c_0\). Then \((s_u,t_u,c_u)=L(A,B,C)\) for Wirtinger derivatives. Where \(L\ne0\) the complex tangent equation becomes \(Ax+By+C=0\). If \(\operatorname{Im}(A\bar B)\ne0\), solve its real and imaginary parts uniquely for real \(x,y\), and set height \(sx+ty+c\).

## Why it works

CHECKED. Differentiating arguments gives \(s_u=i\gamma'/[2\pi(1+\gamma)]\) and \(t_u=s_u/\gamma\). Since \(\gamma'/\gamma=A'/A-B'/B\), zeros of \(\gamma'\) cancel simultaneously in all three derivatives. Prescribe tangent directions by the roots of \(A,B,A+B\) and match boundary jumps by residues of \(CL\).

## Limits

ARGUED. At a common zero the unreduced equation is vacuous. Use continuation only where the real system permits it. For an annulus check real periods and both boundary constants. Even a local solution does not ensure injectivity, admissible slope or global variational optimality. I did not check the global examples.

## Tried on

- ARGUED · Yang–Mills (2026-12-29), no use seen. The method needs a two-dimensional harmonic surface description.
