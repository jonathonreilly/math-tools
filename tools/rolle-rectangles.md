---
name: Vandermonde-weighted concavity at maximal root count
does: Rule out the maximum number of positive zeros by comparing products across exponent rectangles.
use_when: The coefficients of a sparse polynomial factor into rows and columns, making magnitude products cancel.
kind: rigidity
field: Real algebraic geometry
status: proved
checked: CHECKED the Rolle reduction, strict concavity and rectangle factor by hand. Remaining polynomial sign certificates and Lean archive not replayed.
source: https://github.com/sarveshkapre/discoveries/blob/8c8e8715d8111c91f8149a639cdd40c64316693c/solves/eight-positive-roots/reading-2026-12-26.pdf §2 Lemma 2 and §3, pp. 2–3
found: 2026-12-28
---

## Statement

PROVED. Let $\sum_{i=1}^m c_i e^{\lambda_i t}$ have distinct increasing real exponents, real nonzero coefficients and $m-1$ distinct real zeros. Then $\log H_i$, $H_i=|c_i|\prod_{l\ne i}|\lambda_i-\lambda_l|$, is strictly concave on these abscissae. In particular three distinct zeros of $A-Be^{wt}+Ce^{dt}-De^{(d+w)t}$ with $0<w<d$, $A,B,C,D>0$ require $(d+w)^2AD<(d-w)^2BC$.

## Why it works

CHECKED. Keep any three terms by applying $\partial_t-\lambda_l$ for all the others. Each is a derivative after exponential conjugation, so at least two distinct zeros remain. The outer signs must agree, since otherwise division by the middle exponential gives a strictly monotone function. For gaps $p,q$ between retained exponents the zero equation is $qH_i e^{-pt}+pH_k e^{qt}=(p+q)H_j$. Weighted AM–GM is strict at one of the two roots, giving strict concavity. For a rectangle add the two interior inequalities against the endpoints. Endpoint factors are $wd(d+w)$ and interior factors $wd(d-w)$. For a larger support include the eliminated factors first.

## Limits

ARGUED. This is necessary only at saturation. A plain rank-one coefficient rectangle would have AD = BC and fails immediately, but deleting outside exponents alters that equality.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No direct use. Infinite transfer spectra need not saturate a finite root bound.
- Real τ-conjecture (2026-12-28) · ARGUED. Try rank-one rectangles after x = exp(t). The obstruction weakens as soon as several zeros can be lost.
