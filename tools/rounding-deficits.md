---
name: Spectral crossing by a bounded rounding deficit
does: Reduce a Jacobi instability search at arbitrary binary precision to a fixed number of rounded patterns.
use_when: An extremal spectral inequality nearly saturates while entries move on a floating-point grid.
kind: rigidity
field: Numerical linear algebra
status: proved
checked: CHECKED by hand the spacing bootstrap, deficit cut and triangle test. No replay of the attached proofs.
source: https://hexagonmath.org/2612.08275v1 §2 reduction lemma and §§3–4
found: 2026-12-26
---

## Statement

PROVED. Let $A$ be a real symmetric positive definite $4\times4$ matrix with diagonal one, condition number $\lambda_{\max}/\lambda_{\min}<3$, and $\rho(I-A)<1$. Round entries once to binary precision $p\ge4$ including the leading bit, unrestricted exponents, nearest with even ties. If $\rho(I-R_pA)>1$, set $D=2^{p+1}$ and $H=\lceil D/3\rceil$. After a diagonal sign change all off-diagonal entries of $A$ are positive and
$$D(R_pA)_{ij}=H-d_{ij},\quad d_{ij}\in\mathbb N_0,\qquad
\sum_{i<j}d_{ij}\le\begin{cases}2&p\ \mathrm{even},\\4&p\ \mathrm{odd}.\end{cases}$$

## Why it works

CHECKED. Write $X=DA,Y=DR_pA$. Since $\lambda_{\min}(X)>D/3$, a row error of at most 3 leaves $Y$ positive, forcing its top eigenvalue above $2D$. Thus $\lambda_{\min}(X)>(2D-3)/3$. Pair differences and sums bound $|X_{ij}|<D/3+1<D/2$. Now the row error is at most $3/2$, giving $|X_{ij}|<D/3+1/2$ and $|Y_{ij}|\le H$.

Set $d=H-|Y_{ij}|$. The three remaining eigenvalues of $Y-DI$ must balance one larger than $D$. Squaring gives $\sum d(2H-d)<6H^2-2D^2/3$, equal on the right to $4H-2/3$ or $8H-8/3$. Monotonicity first excludes $d\ge3$ or $5$ respectively ($H\ge11$ or $22$). Hence $|Y_{ij}|\ge D/4$ lies on the unit grid. Bounding $2H-d$ below by $2H-2$ or $2H-4$ gives the sums. A triangle of negative product can be switched all negative. Its constant vector bounds the minimum of $X$ by $H+4$ or $H+7$, below $(2D-3/2)/3$. Switch along the first row.

## Limits

The conclusion only localizes the cells. Use Rayleigh tests inside each cell, respecting which endpoints are ties. The strict crossing excludes a rounded eigenvalue exactly 2. Double rounding and exponents near underflow change cells. I did not check the binary64 minimizer.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. A fixed four-dimensional matrix size and a near-extremal trace do not model the growing transfer spectrum.
