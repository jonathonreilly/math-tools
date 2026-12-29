---
name: Obstruction to cancelling an idempotent via the plane of squares
does: Construct a bilinear algebra with no multiplicative basis that gains one after adjoining a scalar factor.
use_when: A basis may multiply up to scalars and a projected closed family has one redundant line.
kind: counterexample
field: Nonassociative algebra
status: proved
checked: CHECKED by Codex. Checked the sign parametrization, the trace exclusion and final elimination by hand.
source: https://hexagonmath.org/2612.09670v1 §§2–4, augmentation algebra and nonexistence proof.
found: 2026-12-28
---

## Statement

PROVED. Set $\alpha=(1+i)/4,\ \beta=(1-i)/4$. For $x,y\in\mathbb C^3$ put $(p,q,r)=(x_0y_1,x_1y_0,x_2y_2)$ and
\[
x*y=(\alpha p+\beta q-ir,\alpha p+\beta q+ir,\beta p+\alpha q).
\]
There is no basis whose pairwise products are zero or multiples of basis vectors. Yet with componentwise multiplication on $A\times\mathbb C$ there is a strictly closed basis $((s-it,s+it,st),1)$, $s,t=\pm1$. Both assertions (allowing zero products) persist after appending any finite zero-product summand.

## Why it works

CHECKED. For signs $(s,t),(u,v)$ write $D=su+tv,E=sv-tu$. The output signs are $(D-E)/2,stuv$, whose product is $(D+E)/2$. Independence follows from the four sign characters. Zero summands cancel by retaining all basis vectors whose auxiliary coordinate vanishes and extending their projections inside the projected spanning family. Every nonzero product already lands on a retained line.

PROVED obstruction. The map on $(p,q,r)$ is invertible and $\Phi(x)=x_0+x_1-2x_2$ gives $\Phi(x*y)=i(p-q)$. A basis needs a line in $H=\ker\Phi$ since some square is nonzero. A square-zero line would be a first or second coordinate axis. Its two ordered products with a basis vector having the opposite coordinate nonzero are independent outside $H$ and off that axis, leaving too few lines. Two basis lines in $H$ force their opposite products onto the one remaining line with opposite coefficients. Inverting gives $p+q=r=0$, forcing the lines $(1,-1,0),(1,1,1)$. The latter square lies on neither. Thus every square lands on the unique $H$ line.

CHECKED. Normalize this line to $w=(1-iz,1+iz,1)$ (a zero last coordinate would give a square with nonzero last coordinate). Then $w*w=w/z$, $z^3+z=2$. Right multiplication is invertible and permutes basis lines. Swapping the other two would give trace $1/z$ instead of $(1-z)/2$, impossible since $(z+1)(z^2-z+2)=z^3+z+2$. Thus both others are eigenlines. Their squares force representatives $(w_0 x,w_1/x,1)$ with $x\ne1$. Substituting, eliminating the eigenvalue using the last coordinate and cancelling $x-1$ gives quadratics with coefficient triples $(1-iz,1-i(1+z),1)$ and $(1,1+i(1+z),1+iz)$. Subtraction gives $[-i(2+z)-z-z^2]x=z^2$, at most one line.

## Limits

ARGUED. This concerns arbitrary bilinear products. Associativity is not imposed. I did not replay the author's Lean development or audit minimality in dimension two.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use. The transfer operator algebra is associative. This example warns against projecting a multiplicatively closed family through vacuum removal and assuming a basis survives.
