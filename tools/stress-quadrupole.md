---
name: Sharp quadratic probe of an equilibrated stress
does: Project a delayed observation onto compact symmetric solenoidal stresses to get a sharp second-order coefficient.
use_when: A measured density fixes the divergence but hidden stresses may vary arbitrarily fast.
kind: bound
field: Linearized gravity
status: proved
checked: CHECKED by Codex (differentiating the projection and computing its ball moment).
source: https://hexagonmath.org/2612.07463v1 §§3–6.1, (6)–(9)
found: 2026-12-27
---

## Statement

PROVED. On the three-dimensional unit ball use volume averages for the Frobenius inner product and rms norm. Let $S(s,y)$ be real symmetric, measurable, of rms at most one at each time, with zero extension divergence-free in space. Write $z=y_3$, $e=\operatorname{diag}(1,-1,0)/\sqrt2$. Then
$$
\sup_S|\langle S(s),z^2e\rangle|=2/\sqrt{245}=c.
$$
For a real Schwartz kernel $K$, $0<\lambda\le1$, set $F=\int\langle S(s),eK''(s-\lambda z)\rangle ds$. Then
$$
\left|\sup_S|F|-\tfrac12\lambda^2 c\|K^{(4)}\|_1\right|
\le \tfrac16\lambda^3(\|K^{(5)}\|_1+2\|K^{(6)}\|_1).
$$
CHECKED. This normalized probe follows from the paper's calculation. The spatial supremum is unchanged for smooth stresses compactly supported inside the ball.

## Why it works

Test the divergence against linear and quadratic polynomials. The mean vanishes and the first moment is antisymmetric in the first two slots and symmetric in the last two, forcing zero. With $p=|y|^2,v=ey,q=y\cdot v,n=e_3$, the projection is
$$
P=((3p-1)e-2(v\otimes y+y\otimes v)+2qI)/7.
$$
CHECKED. Its divergence numerator is $(6-10+4)v$, and $7Py=(p-1)v$. Subtracting $P$ from $z^2e$ gives the symmetric gradient of $((3-2p+14z^2)v+qy-7zqn)/21$. Hence the squared norm equals $(3/7-1/5-4/35)/7$ by isotropic fourth moments. Shrink the zero extension by $d<1$, mollify inside the remaining margin and divide by $c$. The probe gives $d^5 c$ since convolution adds only lower moments. Expand the filter alone, bound the local supremum of its fifth derivative by its value plus the integral of the absolute sixth derivative on the unit neighborhood, and align the sign with $K^{(4)}$.

## Limits

Zero boundary traction is essential. A divergence equation restricted to the interior allows constant stresses. No check of the paper's autonomous material evolution or relativistic realization.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, no direct use. A Ward identity could suppress low moments of a localized stress difference. A constant conserved stress on a torus already defeats the mean cancellation without a support or flux condition.
