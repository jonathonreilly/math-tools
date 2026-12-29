---
name: Changing one period to recover bounded difference counts
does: Localize across a thin annulus in a rational strip and replace the transverse period by the reciprocal line width.
use_when: The old lattice repeats a frequency difference many times, but each longitudinal line has a narrow transverse band.
kind: multiscale
field: Harmonic analysis
status: proved
checked: CHECKED by Codex by tracking the two resampling moments and the line count.
source: https://github.com/long-mathematics/schrodinger-observability/blob/d218d65931150c960519dd1bea356ef6f2c433de/papers/periods.pdf §3.3, pp. 6–7. Sharper version in https://github.com/long-mathematics/schrodinger-observability/blob/d218d65931150c960519dd1bea356ef6f2c433de/papers/strips.pdf §§2.3–2.5, pp. 4–6.
found: 2026-12-28
---

## Statement

PROVED in the sharpened strip argument. Use probability measure on a square torus of side $P=N|v|$ with arbitrary twists, where $v$ is a nonzero primitive integer direction. Set $M=N/T\to\infty$, $T\to\infty$, $K=\max(1,M^2/R)$ and $R\gtrsim M^{4/3}$. Take finite unit sums $u=\sum c_{ny}e^{i(x_na+yz)}$ on a single positive longitudinal sector, $x_n\asymp R$, $cY\le|y|\le Y$, $Y\ge K$, $|v|Y\lesssim M$, $c>0$ fixed. Suppose $\sum |c_{ny}|^2 T^2(x_n^2+y^2-R^2)^2=O(1)$ and $\|1_Au\|_2=o(1)$ for static masks with uniformly thick lifts. One may pass to a $P$ by $H=TY$ rectangle with zero transverse twist, a copied uniformly thick mask, unit sums still satisfying those two estimates, transverse coordinates comparable in magnitude to $Y$ and, on every fixed inner shell $||p|^2-R^2|\le J/T$, bounded ordered multiplicity $O_{J,d}(1)$ of each difference $|h|\ge dK$, $d>0$ fixed. Uniform thickness means a fixed positive area fraction in every square of some fixed side.

## Why it works

Choose smooth $\rho$ supported strictly in $(-1/2,1/2)$ with unit $L^2$ norm. Copy the mask at $z+s$ and use $\rho(z/H)u(a,z+s)$, averaging $s$ over the old period. The seam leaves a full original test square inside a larger test square. The new coefficients at $y'_k=2\pi k/H$ are $\sum_y c_{ny}e^{iys}\widehat\rho(2\pi k-Hy)$ with the unnormalized radian transform. CHECKED averaging kills mixed terms. Writing $r=H(y'_k-y)$, the extra scaled error is at most $2|r|+r^2/(TY^2)$. Rapid decay gives bounded expected second moments of scaled energy error and of $H$ times distance to the old line spectrum. Bias the center by squared norm, normalize, apply Markov and truncate both errors at $\sqrt T$.
 
Each signed line has $O_J(1)$ grid sites on the inner shell by subtracting squares. For common difference $h$, first endpoints vary by $O(J/(T|h|))$ parallel and $O(J/(TR))$ perpendicular to $h$ by the midpoint equations in one sector. Thus the transverse span is $O_{J,d}(1/(TK))$ and the longitudinal span $O_{J,d}(Y/(RTK))$. The line count costs at most a constant times $1+PY/(RTK)\lesssim1+M^2/(RK)\le2$ up to fixed factors.

## Limits

A single transverse band and sector are essential. Paper 13 first uses a wider band with $H=Tb/G$ for lower endpoint $b$ and increasing truncation $G$, at the cost of exponent slack. Paper 16 groups bands using their energies in each moving transverse window to remove that slack. I did not audit every step selecting the band.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no direct use. Copying a transverse mask is harmless to a local integral but period replacement changes a gauge partition function and its winding sectors.
- Planar thick-set observation (2026-12-28) — PROVED an ingredient above a quadratic frequency cutoff. For smaller radii the surviving cap scale $K$ may grow.
