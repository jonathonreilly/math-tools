---
name: Recentering padded residual boxes by coverage
does: Turns a strict inner versus outer mass surplus in a sheared box into one on a small cube with explicit discount.
use_when: A change of integer coordinates has distorted the residual windows and the surviving measure can be atomic.
kind: comparison
field: Additive combinatorics
status: proved
checked: CHECKED by Codex — integrated both coverage functions, including the outer support and boundary cases.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Quasipolynomial-Bounds-for-Arithmetic-Progressions-September-23-2026/paper.pdf §10, Root compression
found: 2026-12-27
---

## Statement

PROVED, in measure form. Let $\mu$ be a finite positive measure on $\mathbb R^m$, $f\ge0$ integrable, $a\ge0$, $0<\gamma\le1$, $T$ invertible, $w_j>0$ and $P=\{y:|(Ty)_j-\ell_j|\le w_j\ \forall j\}$. Write $P^+$ for the same set with radii $(1+\gamma)w_j$. If
$$\int_P f\,d\mu>a\mu(P^+),$$
then for **each** $0<\rho\le\min(1/32,\gamma\min_j w_j/(4\max(1,\|T\|_{\infty\to\infty})))$ some $z\in P+[-\rho,\rho]^m$ satisfies
$$\int_{\|y-z\|_\infty\le\rho} f\,d\mu>
\frac{a}{(1+\gamma)^m}\mu\{\|y-z\|_\infty\le(1+\gamma)\rho\}.$$

## Why it works

CHECKED. Integrate in Lebesgue measure over the displayed center set. Each $y\in P$ contributes the entire center cube of volume $(2\rho)^m$. Any point counted on the right lies within $(2+\gamma)\rho$ of $P$, so its transformed deviation is at most $\gamma\min_j w_j$ beyond the old box. Its center volume is at most $(2(1+\gamma)\rho)^m$. The integrated strict inequality picks a center even for a singular $\mu$.

PROVED. In the source, equal-weight terms in a triangular polynomial target are linear with constant coefficients. Integer shears reduce them before applying this comparison to $y=b-T^{-1}C$. Make the same substitutions in all later polynomials. No new slot is required.

## Limits

Nonnegativity pays for extra inner coverage. Small surplus does not justify taking the same threshold without the discount. Budget $m\log(1+\gamma)$, plus a width cost controlled by the narrowest old radius and the shear norm.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · A coarse field chart with inner and outer cutoffs could retain a normalized surplus after recentering. Count the coordinates actually localized. If $m$ grows like the volume at a fixed padding fraction the discount kills a uniform surplus. Untested.
- Quantitative multidimensional recurrence (2026-12-27) · ARGUED · Try this when a polynomial return produces sheared Bohr windows. Test the inverse chart norm and the total padding over all steps. Open.
