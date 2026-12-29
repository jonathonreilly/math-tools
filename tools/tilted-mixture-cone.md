---
name: A covariance completion test after multiplicative selection
does: Preserve monotone one-factor constraints through selection and certify obstructions on partially observed pairs.
use_when: Binary coordinates are conditionally independent given one ordered latent variable and selection factorizes.
kind: comparison
field: Probability and statistics
status: proved
checked: Codex checked the tilted law and a stronger completely positive necessary condition.
source: https://hexagonmath.org/2612.06700v1 §3 Theorems 1A–1B
found: 2026-12-26
---

## Statement

PROVED. Let finitely many bits be conditionally independent given a scalar $D$, with nondecreasing success functions $r_i(D)$. Reweight their joint law proportionally to $\prod_i q_i^{X_i}$ with $0<q_i\le1$. Write $p_i$ for the new means. Any subset of observed off-diagonal covariances has a symmetric positive semidefinite, entrywise nonnegative completion $\Sigma$ with $0\le\Sigma_{ii}\le p_i(1-p_i)$.

## Why it works

CHECKED. Conditional reweighting preserves the product law with means $f_i=q_ir_i/(1-(1-q_i)r_i)$. The latent law is multiplied by the product of these denominators and renormalized. Under that law $\Sigma=\operatorname{Cov}(f(D))$ works by total covariance. For independent copies $D,D'$, write $\Sigma=\mathbb E[(f(D)-f(D'))(f(D)-f(D'))^t]/2$. Monotonicity lets one take coordinatewise absolute values without changing the product. Thus even complete positivity is necessary, by compactness of the convex hull of the bounded nonnegative outer products. This strengthening is a hand deduction. The diagonal cap follows from $f_i^2\le f_i$.

## Limits

The paper's semidefinite test is a relaxation. With every pair observed, the actual bit covariance already gives a positive semidefinite completion at the caps. Nonnegativity then adds the immediate sign test, while complete positivity can be stricter. Selection coupling coordinates can invalidate the argument. [A common three-site test](archive-covariance.md) can reject even a completely positive completion. No empirical inference checked.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct application. A negative covariance rejects monotone scalar mixing, while gauge-invariant boundary data need not have that form.
