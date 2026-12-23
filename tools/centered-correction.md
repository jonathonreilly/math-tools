---
name: Projection of a self-calibrated predictor onto centered corrections
does: Bound a predictor mean using the covariance of a whole correction sum.
use_when: The uncentered second moment equals the mean and several zero-mean corrections are available.
kind: bound
field: Probability
status: proved
checked: Scan author checked the two-number test, singular Gram formula and correlated signs
source: [2026-12-21 L417–442](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-21-astra63.md#L417-L442)
found: 2026-12-21
---

## Statement

Let $Ef=Ef^2=V>0$, $Ez=0$ for a vector of square-integrable corrections. Put $a=E[fz],B=E[zz^\top]$. Then $V^2\le V-a^\top B^\dagger a\le V-2t^\top a+t^\top B t$ for every $t$. Capturing $a^\top B^\dagger a\ge e^{-\epsilon}V$ implies $V\le1-e^{-\epsilon}$.

## Why it works

Subtract any centered combination and apply Cauchy–Schwarz to the unchanged mean. Minimize on the range of the Gram matrix. A scalar correction uses $a^2/B$ for $B>0$.

## Limits

Keep cross terms. For symmetric signs of correlation $u$ and $f=v+c(X+Y)$ with $2c^2(1+u)=v-v^2$, the mean one-site redraw residual is $(1-u)(f-v)/2$. It captures fraction $1-v$ but averaging squared residuals certifies only $(1-u)(1-v)/2$.

## Tried on

- Yang–Mills mass gap (2026-12-21): Open. For [pairing](pairing-projection.md) with $4\mid D$ average the 24 active direction/parity residuals under the unswapped law. Require $a^2\ge e^{-0.01}BV$. A conditional energy lower bound alone gives no upper bound for $B$.
