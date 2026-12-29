---
name: Amplifying a layer test down geometric scales
does: Convert a bound containing a local squared deficit into a uniform bound by propagating a hypothetical excess inward.
use_when: A bad test buys a stronger test at the next radius with the same absolute error budget.
kind: multiscale
field: Variational estimates
status: proved
checked: CHECKED by Codex by rescaling, including the zero-budget case. Lean 4.36.0 checked the revised recurrence and its implication for the far branch.
source: https://doi.org/10.5281/zenodo.25652498 §5.2 Lemma 5.3 and Proposition 5.4, p. 10. The unreduced quadratic cost with the improved trial is an extension.
found: 2026-12-26
---

## Statement

**PROVED.** Fix $R>0,\beta\ge0$ and $0\le D(u)\le z<\infty$ for $0<u\le R$. For real $w$ let $P(u,w)$ imply both
\[
wu^3\le82\beta^2+\tfrac{13}{60}(D(u)u)^2,\qquad
P(19u/20,\ w+D(u)^2/(19u)).
\]
Then $P(r,w)$ for $0<r\le R$ implies $wr^3\le360\beta^2$.

**CHECKED, variant keeping a linear cost.** For real sequences $X_j,Y_j$ suppose
$$X_j\le \tfrac12+\tfrac{44}{37}Y_j+\tfrac16Y_j^2,\qquad
X_{j+1}=(999/1000)^3(X_j+Y_j^2/999).$$
If $Y_j^2\le60$ at any index then $X_0<20$. This is useful when the cost has a linear term that would otherwise be absorbed by completing the square first.

## Why it works

**CHECKED.** Set $X=wu^3$, $Y=(D(u)u)^2$. For $X>360\beta^2$, $Y>\frac72 X$ since $(1-82/360)60/13>7/2$. Hence
$X'=(19/20)^3(X+Y/19)>(19/20)^3(1+7/38)X>X$.
This gives $Y_j>7X_0/2>0$ forever whereas $Y_j\le z^2r^2(19/20)^{2j}$. Using $X_0$ also works when $\beta=0$.

For a different normalization $X'\ge q^p(X+cY)$, $X\le A+bY$ with $0<q<1$, $p,b,c>0$, growth above $X_*$ follows if $X_*>A\ge0$ and $q^p[1+c(1-A/X_*)/b]>1$.

**CHECKED.** In the variant, $X\ge20$ forces $50Y^2>151X$. Otherwise $(5Y-39)^2\ge0$ gives $390Y\le25Y^2+1521\le(151/2+1521/20)X$ and hence $Y\le.39 X$. Substitution in the cost yields $X<X$. As $(999/1000)^3(1+151/(50\cdot999))>1$, a state at or above 20 persists and forces $Y^2>60$ forever. The ordered-ring proof is Eighty.tower.

## Limits

The source's $\beta$ is a budget scale, unrelated to the Wilson bare coupling. At a finite stopping depth $J$, to contradict a violation one still needs an upper bound for $X_J$ smaller than the propagated lower bound, or decay of $Y_J$.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open. For nested physical cuts, try to make $X$ a test of the joining cost and $Y$ the excess recovered by adding the next shell. Check the dimensionless coefficient before bounding errors. With volume scaling $p=4$, halving and negligible $A$, one needs $c/b>15$ for this strict test. An area loss per shell or identical gain in the weak U(1) test would defeat it. No Wilson recursion established.
- Ionization conjecture (2026-12-26) · ARGUED, open. With the eighteen-box trial and $x=Z^{1/42}$, start at $r=3/(10x^5)$. Use $X=wu^3/x^{62},Y=D(u)u/x^{31}$ for the value $w$ of a radial layer test and missing interior charge $D(u)$. The smaller radius controls the constant term, and the packing controls the linear term. The revised recurrence works conditionally as detailed in coverage.md. It leaves the discrepancy budget in the exponent.
