---
name: Repairing a facet violation in an unobserved direction
does: Turn a signed table into a convex combination preserving a family of linear observations by solving small positive-semidefinite tests.
use_when: Only a low-dimensional subspace of the rows is observable and a single facet is problematic.
kind: construction
field: Convex geometry of minor tables
status: conditional
checked: Codex checked the rank-one correction, right inverse and coefficient signs
source: https://hexagonmath.org/2612.05896v1 §7, harmonic block and repairing one face
found: 2026-12-22
---

## Statement

PROVED (linear algebra form). Let $\mathcal B$ be a real linear space of square matrices with mass functional $m$, and columns of $K$ the vectorized allowed tables of mass one on a face $\langle C,X\rangle=\ell$. Use the Frobenius pairing. Assume
\[
 \mathrm{im}K=\{X\in\mathcal B:\langle C,X\rangle=\ell m(X)\}.
\]
Identify vectors and matrices throughout. Let $X\in\mathcal B$, $m(X)=1$, $\delta=\langle C,X\rangle-\ell$, $B=K^+$ the Moore–Penrose inverse with row matrices $B_j$, $q=B X+d$, $Kd=0$. For a full column rank real $Y$, assume $Y^t C Y$ invertible, and put $G=Y(Y^t C Y)^{-1}Y^t$. For every unit $h\in\mathrm{im}Y$, require $E_h=h(Gh)^t\in\mathcal B$ and $m(E_h)=0$. Suppose
\[
 Y^t(q_j I-\delta\,\mathrm{sym}(B_jG))Y\succeq0\quad\text{for every }j,\qquad
 \mathrm{sym}(A)=(A+A^t)/2 .
\]
For any family of linear readings annihilating a common such $E_h$, the readings of $X$ are realized simultaneously by one mixture of columns of $K$.

## Why it works

CHECKED. For $h=Yz$, $h^tCGh=h^th=1$. Hence $X'=X-\delta E_h$ lies in $\mathrm{im}K$ with mass one. Its representing coefficients $BX'+d$ equal $q_j-\delta h^tB_jGh$ and are nonnegative by the tests. Their sum is one. In the paper's five-dimensional harmonic block the left factors of all readings with one spectrum fixed span at most four dimensions, leaving $h$ perpendicular to all of them.

## Limits

The mixture can depend on the family. This is a sufficient certificate with a fixed nullspace correction. I did not replay the order-five numerical tables.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · Open. Try a finite spin-network marginal where a family of seam readings ignores one tensor direction. Kill the idea if the partition normalization varies along the correction or the face lacks the stated span.
- Marcus–de Oliveira conjecture (2026-12-22). ARGUED · Open. Test simultaneous readings for a fixed spectrum before attempting common weights for all spectra.
