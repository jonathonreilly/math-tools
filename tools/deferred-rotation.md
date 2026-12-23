---
name: Deferred compensation with a common scaled rotation
does: Bound errors of a two-row update without renormalizing its high and low words each time.
use_when: A long elimination shares rounded coefficients across many columns or right-hand sides.
kind: bound
field: Numerical linear algebra
status: proved
checked: CHECKED here by hand, exact weighted identity and accumulation of low-tail errors
source: https://arxiv.org/pdf/2612.32119v1 Appendix D.3 pp. 38–39, equations (35)–(41), Lemmas D.4–D.5
found: 2026-12-22
---

## Statement

PROVED (ordinary branch). Use binary round-to-nearest with unbounded exponents, unit roundoff $0<u<1$, correct fused multiply-add and exact product and sum residuals. Assume positive stored weights $f,g,f',g'$ and floating coefficients $\alpha,\beta$ with $\alpha=\tau(f/g)\beta$, $s=1+\alpha\beta$, $f'=fsd_1$, $g'=gsd_2$, where $\tau,d_1,d_2\in[\rho^{-1},\rho]$, $\rho=(1-u)^{-2}$. Set
\[
G=\operatorname{diag}(f',g')^{-1/2}
\begin{pmatrix}1&\alpha\\-\beta&1\end{pmatrix}\operatorname{diag}(f,g)^{1/2}.
\]
Let $h,l$ be arbitrary high and low vectors in coordinates scaled by old inverse square roots. Compute on **unscaled** words. For each form $v+aw$ ($a=\alpha$ or $-\beta$, with corresponding row order), compute rounded product $p=aw_h$ with exact tail $t$, rounded sum $v_h+p$ with exact tail $e$, store the sum as high and $\mathrm{fl}(\mathrm{fl}(t+e)+\mathrm{fma}(a,w_l,v_l))$ as low. Let $h',l'$ denote the outputs scaled by new inverse square roots. With $b=u(2+u)$,
\[
\|G^{\pm1}\|_2\le\rho,\quad
\|h'-Gh\|_2\le\rho b\|h\|_2,\quad
\|h'+l'-G(h+l)\|_2\le\rho b(b\|h\|_2+\|l\|_2).
\]

## Why it works

CHECKED expand $(v+\alpha w)^2/f+\tau(w-\beta v)^2/g=s(v^2/f+\tau w^2/g)$. Compare the two weights before removing $\tau$, then pay for $d_i$. The product-only part is a scaled permutation bounded by $\rho$. Two roundings give high error $\Delta$ bounded by $\rho b\|h\|$. The exact tails sum to $-\Delta$. Rounding this sum, the low FMA and their addition costs at most $b(\|\Delta\|+\rho\|l\|)$. The source puts disjoint rotations in layer $i+j-2$ to keep serial dependency depth linear.

## Limits

The bound is relative to the computed common map. Large low words still cost first order. I did not replay the author's Lean proof, the full solver's conditioning estimate or the hardware tests. Underflow can break the residual identities.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no direct analytic gain. For exploring ill-conditioned finite systems, reject any proposed certificate omitting exponent bounds or input error. No floating result here carries proof weight.
