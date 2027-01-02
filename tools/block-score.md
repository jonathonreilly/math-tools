---
name: Two-scale entropy bound from block scores
does: Combines a coarse logarithmic Sobolev inequality with conditional block inequalities at a cost depending on overlap and score size.
use_when: Given a set of boundary variables the interiors separate and each exterior derivative receives only a few contributions.
kind: multiscale
field: Functional inequalities and Yang–Mills theory
status: proved
checked: CHECKED the covariance estimate and the two by two matrix version. The latter is a refinement derived here.
source: https://airr.science/papers/ARR-2026-4YCG5SA1MT9FF94A/ · Lemmas 3.2–3.4 and https://airr.science/papers/ARR-2026-2N1M46ZTAB8CP9D1/ · Lemmas 2.2–2.3 and 3.3
found: 2027-01-01
---

## Statement

**CHECKED.** Use compact boundaryless Riemannian factors and a smooth positive density for $(X,Y)$ relative to product volume. Given $Y=y$, the $X_i$ have independent laws $\nu_i^y$. Suppose the law of $Y$ and each $\nu_i^y$ have uniform constants $C_Y,C_X$ respectively in $\operatorname{Ent}(f)\le 2C E|\nabla\sqrt f|^2$ for positive smooth $f$. Write $\nabla_Y\log p(x\mid y)=\sum_i(\Phi_i(x_i,y)-E_{\nu_i^y}\Phi_i)$. Each vector has norm at most $\Gamma$ before centering, and each $Y$ coordinate belongs to at most $q$ supports of $\Phi_i$. A valid constant for the full law is
$$
 \lambda_{\max}
 \begin{pmatrix}C_Y&C_Ym\\ C_Ym&C_X+C_Ym^2\end{pmatrix},
 \qquad m=\Gamma\sqrt{qC_X}.
$$

## Why it works

**PROVED** in the source for the rectangular setting with a Young inequality at the last step. For $g=E[f\mid Y]$, differentiate $g$ to get the mean derivative plus block covariances. With the other blocks fixed, tilt $\nu_i^y$ by $f/E_i f$. Pinsker and duality give $\|\operatorname{Cov}_i(f,\Phi_i)\|^2\le 2\Gamma^2 (E_i f)\operatorname{Ent}_i(f)$. Average over the remaining blocks using Cauchy–Schwarz, add at overlap $q$, divide by $4g$ and apply the block inequalities. **CHECKED.** With $a^2=E|\nabla_Y\sqrt f|^2$ and $b^2=E|\nabla_X\sqrt f|^2$, this gives $\|\nabla\sqrt g\|_2\le a+mb$. Entropy decomposition and conditional tensorization give $2C_X b^2+2C_Y(a+mb)^2$.

## Limits

**PROVED.** With $G\subset U(d)$ compact connected, the Hilbert–Schmidt metric and planar weight $\exp(\beta\operatorname{ReTr} U)$ on an embedded rectangular grid, gluing a block of $n$ faces gives the $n$-fold convolution evaluated on the boundary product. Here $q\le2$ and $\Gamma^2\le P d\beta^2$ for maximum perimeter $P$. Differentiating one convolution factor gives a probability average of its score. **ARGUED.** The inequality requires a true coarse constant and uniform conditional constants. It only compares functional inequalities.

## Tried on

- Yang–Mills mass gap (2027-01-01) · **CHECKED · Failed for exact planar closure in four dimensions.** Condition on the four transverse staples around an internal link of a two-square rectangle. They leave a nonconstant factor under the convolution. The general estimate remains open for a multiscale argument with the actual marginal. A stochastic relaxation estimate still needs a route to a thermal trace.
