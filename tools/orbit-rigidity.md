---
name: Orbit degree and square-class obstruction
does: Exclude homogeneous additive actions by forcing a low-degree sum of powers on each orbit.
use_when: The highest part of a function is a sum of powers and the action has a known weight sign.
kind: rigidity
field: Affine algebraic geometry
status: proved
checked: Codex rederived the degree inequality, checked the field of the leading coefficients and tested the opposite sign.
source: https://github.com/openai/math/blob/25d68c071b/preprints/An-explicit-failure-of-complex-affine-space-cancellation-September-23-2026/paper.pdf §6 and end of §5 and https://github.com/openai/math/blob/25d68c071b/preprints/A-stable-coordinate-that-is-not-a-coordinate-in-four-variables-October-5-2026/stable-coordinate-four-variables.pdf §5
found: 2026-12-26
---

## Statement

**PROVED.** Put $C=\mathbb C[a,d,b,c,u]/(ac-bd-1)$ with weights $(1,1,-1,-1,0)$. A locally nilpotent derivation $E$ homogeneous of weight shift $e\le0$ satisfying
\[
 E^2(a^3b-a^2u^3-d^2)=0
\]
is zero. For $e=0$ the same conclusion follows from $E(a^3b+a^2u^2-d^2)=0$ in the quadratic version.

## Why it works

**PROVED.** Use auxiliary degrees $(0,3,-3,0,2)$ in the cubic case. The largest shift component $F$ of a nonzero $E$ is nonzero, retains $e$, and is locally nilpotent by taking the highest possible shift in every iterate. Now $F^2(d^2+a^2u^3)=0$. The orbit polynomials $A,D,U$ of $a,d,u$ under $\exp(tF)$ over $K=\mathbb C(a,d,b)(u)$ satisfy $D^2+A^2U^3=N$ with $N$ nonzero of degree at most one.

**CHECKED.** A common root of the two summands would be double in $N$. If either varies, cancellation requires $M=2\deg D=2\deg A+3\deg U\ge2$. The polynomial abc inequality for pairwise coprime summands and sum bounds $M$ by the number of distinct roots of their product minus one, hence by $\deg D+\deg A+\deg U$. Subtraction gives $\deg U=0$. Cancellation then requires $-u^3$ to be a square in $K$, impossible by its odd order at $u=0$. Counting roots in a larger field never moves the leading coefficients out of $K$.

**PROVED.** For the quadratic case use degrees $(0,1,-1,0,1)$. The highest product $(au-d)(au+d)$ is fixed. Degrees in the additive parameter add, so both factors and then $a,d,u$ are fixed. In both cases the determinant gives
\[
 F(b)=aH,\qquad F(c)=dH,\qquad H=cF(b)-bF(c).
\]
Over $\mathbb C(a,d,u)$ this is a derivation of a polynomial line, hence a translation by local nilpotence. So $H$ belongs to that field. The charts inverting $a$ and $d$ allow denominators supported only on $a$ and only on $d$, respectively. Therefore $H\in\mathbb C[a,d,u]$, which has no weight $e-2$.

## Limits

**CHECKED.** At shift $+2$, $E(b)=a,E(c)=d$ with other generators fixed preserves the relation and sends the cubic expression to $a^4$, then to zero. The sign is decisive. The proof also loses coprimality if the orbit sum can have double roots. I used the classical polynomial abc bound without independently auditing its proof.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED.** No direct use. The determinant presentation alone gives neither a polynomial flow of the Wilson weight nor a trace bound.
- Zariski cancellation in dimension three (2026-12-26) — **ARGUED, open.** Test any lower-dimensional replacement of the determinant ring first for the forbidden square in its own fraction field.
