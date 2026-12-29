---
name: Determinant-preserving shear for hypersurface coordinates
does: Eliminate a nonlinear equation while keeping its determinant invariant and track a coordinate that straightens after stabilization.
use_when: An equation is a quadratic contraction of a two by two matrix minus its skew coordinate and a parameter.
kind: construction
field: Polynomial automorphisms
status: proved
checked: Codex checked the square-zero inverse and the shift of the skew coordinate by hand.
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-stable-coordinate-that-is-not-a-coordinate-in-four-variables-October-5-2026/stable-coordinate-four-variables.pdf §2, both coordinate changes and https://github.com/openai/math/blob/25d68c071b/preprints/An-explicit-failure-of-complex-affine-space-cancellation-September-23-2026/paper.pdf §2, higher-order shift
found: 2026-12-26
---

## Statement

**PROVED.** In $\mathbb C[p,s,u,F,J]$ set
\[
 M=\begin{pmatrix}F&s-u\\s+u&-p\end{pmatrix},\quad
 x=-\det M,\quad e=(x,-J)^t,\quad n=(J,x)^t,\quad
 H=e^tMe-J-u.
\]
In the quotient by $H$, the entries of $M'=(1-2ne^t)M$, written in the original pattern with primes, satisfy $u'=-J$. The other three parameters and $J$ are free coordinates. In them
\[
 x=(s')^2-J^2+p'F',\qquad p=p'-2x(x(s'+J)+p'J).
\]
This last polynomial becomes a coordinate on adjoining one variable.

## Why it works

**CHECKED.** Since $e^tn=0$, the left multiplier has determinant one and inverse $1+2ne^t$. The vectors depend only on fixed data $x,J$. Half the difference of the two off-diagonal entries changes by $-e^tMe$, so $H=-J-u'$. The inverse bottom right entry recovers $p$.

**PROVED.** To straighten $p$ instead, put $y=s+x(x+u^2)$ and $z=sx+pJ$. Then $xy-z(z+1)=p(H+u)$. Inverting $p$ makes $x,y,z,u$ coordinates over $\mathbb C[p,p^{-1}]$ by solving successively for $s,F,J$. At fixed $p,x,y,z$, the derivation $\Delta=-p\partial_u$ sends $(s,F,J)$ to $(2pxu,-4sxu-2u,-2x^2u)$, so restricts to the polynomial ring. Its exponential with new parameter $w$ replaces $H$ by $H+pw$. Write $x_0=s^2-u^2$. Change $(F,J)$ to
\[
 L=x_0^2 F-(1+2sx_0)J,\quad N=(1-2sx_0)F+4s^2J
\]
with determinant one. Then $H=L-u+pQ$ for a polynomial $Q$. Replace $w$ by $w+Q$ and eliminate $L$.

## Limits

The exponential shift is a known construction. The useful pairing is with the shear that straightens a different presentation. A shift by $p^3w$ needs a [root modulo $p^3$](cylinder-quotient.md) as in 047 §2. Straightening $p$ before adding $w$ is obstructed in 049 §§3–5 by the [lift](moving-divisor.md) and [quadratic rigidity](orbit-rigidity.md). I checked no general classification of stable coordinates.

## Tried on

- Yang–Mills (2026-12-26) — **CHECKED, failed for direct substitution.** At $M=1,J=0$, $x=-1$ and the shear gives a nontrivial triangular unipotent matrix, outside SU(2). Determinant preservation alone cannot change variables on the Haar cycle.
