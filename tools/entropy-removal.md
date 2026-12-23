---
name: Removing rare rectangles by resampling a separator
does: Turn two conditional entropy contractions into a cheap vertex cover of every rare rectangle.
use_when: The endpoints are independent given a middle variable and one can bound how much a tilt of either endpoint reaches the middle.
kind: local-to-global
field: Information theory and combinatorics
status: proved
checked: Codex by hand, reproved with improved exponent and derived the infinitesimal obstruction
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000153-matching-monotone-exponential/tex/dnf.tex#L48-L90 (Removal lemma and random half-tables)
found: 2026-12-22
---

## Statement

PROVED. Let $\bar R$ be a finite law of $X,Z,Y$ with $X\perp Y\mid Z$, $R$ its endpoint law and $\nu,\mu$ the two marginals. Extend every $Q\ll R$ by the same $Z\mid X,Y$ as under $\bar R$. Write $D_Q(U\mid V)$ for the conditional relative entropy against $\bar R$, averaged under this extension, in nats. Assume for all $Q$
$$D_Q(Z\mid X)\le\alpha D_Q(Y\mid X)+\zeta,\qquad
D_Q(Z\mid Y)\le\beta D_Q(X\mid Y),\quad \alpha,\beta,\zeta\ge0,\quad s=\alpha+\beta<1.$$
For any $A,B$, delete subsets of them of total marginal cost $\gamma$ so the remaining rectangle has zero $R$-mass. The minimum cost satisfies $\gamma\le e^{\zeta/2}R(A\times B)^{(1-s)/2}$.

CHECKED improvement. One may replace the two denominators 2 in this bound by $2-s$.

## Why it works

CITED — weighted bipartite max-flow/min-cut gives edge mass $\gamma$ in the rectangle on the support with marginals dominated by $\nu,\mu$. For $\gamma>0$ normalize and minimize $D(Q\|R)=D$ at those fixed marginals. Thus $D_X,D_Y\le\log(1/\gamma)$ and $D\ge-\log R(A\times B)$. Independently redraw the endpoints given $Z$ under the extended minimizer. This preserves those marginals and stays on support. Minimality, data processing and the chain rule give
$$D\le D_{XZ}+D_{YZ}-D_Z\le(1-\alpha)D_X+(1-\beta)D_Y+sD+\zeta.$$
CHECKED. Keeping the marginal subtractions in $D_Q(Y\mid X)=D-D_X$ and its reverse gives the improvement. With $s=\zeta=0$ independent endpoints and equal event masses saturate it.

## Limits

CHECKED diagnostic for $\zeta=0$. The same resampling inequality applies at the minimizer for any feasible marginals. If $f(X),g(Y)$ are centered unit-variance functions with correlation $0\le r<1$, tilt $R$ by $1+t(f-g)$ and prescribe those marginals. The minimizing cost is $t^2(1-r)+O(t^3)$ by testing the entropy dual with $t(f-g)$ and using the trial law for the upper bound. Each marginal costs $t^2(1-r)^2/2+O(t^3)$. Hence $r\le s/(2-s)$. A deterministic common variable can have $r=1$ and no feasible opposite tilt. Full support rules this out. I did not replay the matching lower bound.

## Tried on

- Yang–Mills (2026-12-22) — CHECKED, failed as a cheaper gap hypothesis with zero additive error. In a finite full-support Markov slab the contraction premise already bounds endpoint maximal correlation. ARGUED, open with $\zeta>0$ for removing rare bad boundary pairs. First test whether $\zeta$ stays bounded per physical slab and whether the deletion cost controls the trace-weighted exceptional mass. A bound on probability alone cannot do so.
- Reverse hypercontractivity (2026-12-22) — ARGUED, open for dependent sampling models. Test a partially revealed separator where individual conditional channels tensorize.
