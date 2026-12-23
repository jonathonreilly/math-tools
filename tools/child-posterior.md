---
name: Product of child evidence with the true prior
does: Bound a signed merger by the error remaining after all child predictions.
use_when: Reflected pair data are correlated within each row.
kind: comparison
field: Information theory
status: proved
checked: Dec 18 scan derived (1)–(3), reflection transfer and parity control
source: [2026-12-18 L111–150](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-18-astra63.md#L111-L150)
found: 2026-12-18
---

## Statement

For full-support finite $(X,Y)$ with common marginal $\mu$ split into children, require each child pair $P_i$ to be a mixture of $p\otimes p$. Let $K_i=P_i/(\mu_i\otimes\mu_i)$ and $R_y(x)=\mu(x)\prod K_i(x_i,y_i)/Z(y)$. Then $I(X;Y)-\sum I(X_i;Y_i)=E_yD(P_{X|y}\|R_y)-E_\mu\log Z$, with $E_\mu\log Z\ge0$. The positive part is at most $\sum_j E_P\sum_c(p_j(c)-r_j(c))^2/r_j(c)$ for next-letter laws under the two predictors at the true prefix and $y$.

## Why it works

Give each child an independent separator. Conditional Jensen bounds the log normalizer below by the entropy of the conditional mean of $\mu/\otimes\mu_i$ given those separators.

## Limits

Normalize over future letters. For full conditionals bounded between $l\sigma,u\sigma$ in the marginal and child experiments, $r_j\ge l(l/u)^2\sigma$. Projection need not decrease a signed increment.

## Tried on

- Yang–Mills mass gap (2026-12-18): Open. Independent bands cost zero. Pair density $1+c\prod_i x_i y_i$ over eight fair signs, $0<c<1$, hides all dependence until the last letter, costing $c^2$. Test the same reflected words from the initial thermal cube.
