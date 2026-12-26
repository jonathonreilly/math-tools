---
name: Uniform exponential contacts from affine data and a rational support
does: Eliminates a continuum of temperatures and the singular inverse-temperature endpoint from sign tests.
use_when: The target is a damped exponential with a moving width and exact tangencies.
kind: bound
field: Approximation theory
status: proved
checked: CHECKED by Codex · the rational inequality, parameter extremum and Bernstein products by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-atomic-certificate-for-triangular-lattice-universal-optimality-September-26-2026/paper.pdf §4, parameter polytope and §6, Gaussian divided difference and first right half-cell | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Universal-optimality-of-the-triangular-lattice-September-23-2026/paper.pdf §3, containing parameter boxes and §5, exponential supports
found: 2026-12-22
---

## Statement

**PROVED.** Put $G_z(s)=Qz e^{(1-s)/z}$ with $Q>0,0<z\le Z$. Delete its tangent at $m$ and divide by $v^2$ at $s=m+v$, taking the continuous value at zero. This quotient is at least
$$Q e^{(1-m)/z}
\begin{cases}1/(2z)&v\le0,\\
(3z+v)/(6z^2+4zv+v^2)&v\ge0.\end{cases}$$
At $m=1$ let $A(v),D(v)$ be lower bounds for the *remaining* quotient, including error deductions, at $z=0,Z$ in an affine enclosure, so that its lower bound is $(1-z/Z)A+(z/Z)D$. For $v\ge0$ write $B_0=v^2$, $B_1=v^2+2Zv$, $B_2=v^2+4Zv+6Z^2$. Nonnegativity follows if all four expressions are nonnegative.
$$v(Q+vA),\quad Q(v+Z)+(2B_1 A+B_0D)/3,\quad
Q(v+2Z)+(B_2 A+2B_1D)/3,\quad Q(v+3Z)+B_2D.$$

## Why it works

**CHECKED.** For negative displacement use the lower bound on the second derivative along the segment. Set $x=v/z\ge0$. Clearing the rational bound leaves $e^{-x}(6+4x+x^2)-6+2x$, with initial value and slope zero and second derivative $x^2e^{-x}$. Multiplying the affine remainder by the positive denominator now yields the four Bernstein coefficients above. A zero coefficient at the artificial endpoint need not spoil strict positivity for $z>0$.

**PROVED.** For data containing $w=e^{-2/z}$ and $zw$, retain the dependence $zw=Zw-\Delta$ with $0\le\Delta\le\max_{0<t\le Z}(Z-t)e^{-2/t}$. Differentiation locates the maximum at $\sqrt{1+2Z}-1$. For other products $z e^{-a_j/z}$ one can enclose $z$ and the exponentials in a box and minimize each row $\sum_j(c_j+z d_j)w_j$ at vertices. Keep **one** shared $z$ for the row. The two manuscripts use different enclosures.

## Limits

**ARGUED.** The endpoint interpolation applies to a containing affine model. Applying it directly to the curved data would need a new convexity proof. I did not rerun the polytope or interval tables.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. No direct use unless an exact transfer kernel estimate reduces to such tangencies. Enclosing all weak-coupling weights independently can lose cancellations before the limit.
- ARGUED (2026-12-22) · Untested. Uniform energy bounds for other candidate universally optimal configurations, especially the transition to the hard-core regime.
