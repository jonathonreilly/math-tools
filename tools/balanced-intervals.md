---
name: Balanced intervals at every small length
does: Force many simultaneous blocks with a prescribed total slope and one-sided prefix control from oscillating binary slopes.
use_when: A scale profile has binary derivative and each balanced block consumes a limited budget.
kind: multiscale
field: Real analysis
status: proved
checked: CHECKED by Codex using superlevel components and the first return after a fixed distance
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Endpoint-convergence-for-the-planar-Schrodinger-equation-September-24-2026/paper.pdf §3, balanced subintervals and finite alternation lemmas
found: 2026-12-22
---

## Statement

**PROVED** Let $G$ be Lipschitz on $[0,1]$ with derivative $1_E$ almost everywhere. For interior density points $a<b$ of $E$ and its complement respectively, at every sufficiently small $r>0$ some $[x,y]\subset(a,b)$ satisfies $r\le y-x\le2r$,
$$
 G(y)-G(x)=(y-x)/2,\qquad
 G(x+u)-G(x)\ge u/2\quad(0\le u\le y-x).
$$
For finitely many disjoint such pairs one may take the same $r$.

## Why it works

**CHECKED** Subtract $s/2$ from $G(s)$. Density gives a right increase at $a$ and a left value above the endpoint at $b$. A strict superlevel component between them has equal end heights. In its closure maximize the level admitting a closed interval of length at least $r$ with equal endpoints at that level and no lower interior point. Compactness gives a maximum. No open gap between contacts exceeds $r$, since a closed piece of length $r$ in a longer gap could be raised to a higher level and extended to contacts. From the left endpoint take the first contact at distance at least $r$. Its distance is at most $2r$.

## Limits

**ARGUED** The threshold can depend on every pair. Finite alternation additionally needs a uniform cost per rounded block and bounded total normalized cost, both separate achievements in the paper. No audit of their projection argument.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), no direct use. A binary running-coupling slope is missing. A linear slope strictly between zero and one already falls outside the premise.
