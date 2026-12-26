---
name: Radial inversion with a fixed return multiplier
does: Realize arbitrarily high even algebraic degrees of attracting cycles at fixed odd vector-field degree.
use_when: A high power can be moved into the angular integrating factor and the origin carries extraneous multiplicity.
kind: construction
field: Planar polynomial dynamics
status: proved
checked: CHECKED by scan author by substituting the polar variable, checking orders in the dehomogenized ODE and testing N equal to two.
source: https://arxiv.org/pdf/2612.40505v1 §§2–4 pp. 2–5, Lemmas 2.1, 3.1 and Proposition 4.1
found: 2026-12-26
---

## Statement

PROVED. Let integers $k\ge1,N>k$ or $k=N=1$, $m=N-k$, $E=x^2+2y^2$, $F=1-E^k-NxyE^{k-1}$. The degree-$2k+1$ system
\[
 \dot x=xF-kyE^k,\qquad\dot y=yF+kxE^k
\]
has one periodic orbit, attracting with multiplier $e^{-4\pi}$. It is the nonzero real locus of the absolutely irreducible degree-$2N$ polynomial $E^N-H_m$ where
\[
 H_m(x,y)=2\int_0^\infty e^{-2v}E(x\cos v+y\sin v,y\cos v-x\sin v)^m\,dv .
\]
No smaller-degree polynomial contains the orbit.

## Why it works

CHECKED. Put $a=1+\sin^2\theta$. Since $\dot\theta=kE^k>0$ off zero, $Y=a^N r^{2k}$ satisfies $Y'+2Y=2a^m$ in angle. Its periodic solution is $H_m$ on the unit circle. Differences decay as $e^{-2\theta}$, so the positive fixed radius is unique even for multiple turns. This is how the term $NxyE^{k-1}$ makes the cycle degree grow with no increase in vector-field degree. For $k=1,N=2$ substitution gives $4H_1=5x^2-2xy+7y^2$.

PROVED. For $m>0$ set $h(u)=H_m(u,1)$. Homogeneity gives
\[
 2(mu+1)h-(u^2+1)h'=2(u^2+2)^m.
\]
A common root with $u^2+2$ would have multiplicity at most $m$ by conjugacy but the derivative forces multiplicity $m+1$. All other roots are simple by the same equation. Substitute $(x,y)=(su,s)$ and divide by $s^{2m}$. The result $(u^2+2)^Ns^{2k}-h(u)$ is primitive and Eisenstein at any root of $h$. A discarded factor could only be a power of $y$, excluded on the $x$-axis. For $N=k=1$ use the nonsingular conic. CITED Bézout gives minimal degree.

## Limits

For $N=k>1$ the displayed polynomial factors. The radial map is generally not birational, so tracing a real oval alone cannot certify its degree. Even-degree vector-field extensions were not audited.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No direct use. The scalar angular return map closes exactly here.
- Hilbert's sixteenth problem, second part, ARGUED. This family separates unbounded algebraic complexity from the count of cycles. Its affine return map prevents it from giving unbounded counts. The analogous degree question for quadratic systems is a closer target, but the denominator clearing here starts at cubic degree.
