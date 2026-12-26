---
name: Restoring a missing direction in a determinant comparison
does: Turn a semidefinite comparison on a transverse hyperplane and one outward rank-one term into a full determinant gain.
use_when: A contact Hessian vanishes on one direction oblique to the hyperplane where the center is controlled.
kind: bound
field: Monge–Ampère regularity
status: proved
checked: CHECKED by Codex by a block shear in the oblique basis and an equality example.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-Bi-Holder-Transport-from-Weak-MTW-September-25-2026/paper.pdf §5.6, oblique projection (jets.tex, line 1084 onward)
found: 2026-12-22
---

## Statement

PROVED, in the following reduced form. In $\mathbb R^n$, let $V,W$ be positive definite symmetric matrices, $e$ a unit vector, $q=p\cdot e>0$, and $m,\beta,\gamma>0$. Assume a symmetric $L$ satisfies
$$
 Le=0,\quad L\ge V-\beta pp^T,\qquad
 W\ge mL+\gamma uu^T .
$$
Then
$$
 \frac{\det W}{\det V}\ge m^{n-1}\frac{\gamma}{\beta}
 \left(\frac{u\cdot e}{q}\right)^2.
$$
For $u=p+de$ with $d>0$ the last factor exceeds one.

## Why it works

Use $P=I-ep^T/q$. It projects onto $p^\perp$ along $e$ and $P^TLP=L$, so $L\ge P^TVP$. Choose orthonormal columns $Q$ for $p^\perp$ and use the basis $[Q,e]$ for **both** determinants. The projected block is $A=Q^TVQ$ with a zero last row and column. CHECKED. Subtract multiples of the last basis vector from the other columns to remove their $u$-components when $u\cdot e\ne0$. This shear leaves the projected block unchanged. The numerator is at least $m^{n-1}\det(A)\gamma(u\cdot e)^2$. The denominator is at most $\det(A)V[e,e]\le\det(A)\beta q^2$. For $u\cdot e=0$ the assertion is trivial. Equality is possible for $p=e$, $V=\operatorname{diag}(I,\beta)$, $L=\operatorname{diag}(I,0)$ and $W=mL+\gamma ee^T$.

## Limits

The linear gain in the paper uses $\gamma/\beta\gtrsim K$ with $m$ bounded below independently of $K$. The lower test at the selected endpoint must be controlled before using a density identity at the center. I checked the matrix implication only. A second independent missing direction defeats a single rank-one repair.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. A gauge-fixed quadratic approximation with multiple flat holonomy directions already fails the one-direction hypothesis. Also $m^{n-1}$ can cost exponentially in the volume.
