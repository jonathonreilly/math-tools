---
name: Shifted seam with a finite list of unmatched labels
does: Bound shifted pressure without a dimension factor or a divisible spatial side.
use_when: A translated periodic seam leaves several unfinished boundary identifications per step.
kind: bound
field: Mathematical physics
status: proved
checked: Scan author checked the two-level obstruction to density estimates
source: [Abdul-Hadi, shifted covers, finite theorem](https://github.com/nazeeh111/yang-mills-existence-mass-gap/blob/2b6a78ae7c14ed9453af5314aa8ee58ddef250be/paper/shifted-covers.tex#L94-L162) [Elementary transfer](https://github.com/nazeeh111/yang-mills-existence-mass-gap/blob/2b6a78ae7c14ed9453af5314aa8ee58ddef250be/paper/shifted-covers.tex#L392-L445) [realignment](https://github.com/nazeeh111/yang-mills-existence-mass-gap/blob/2b6a78ae7c14ed9453af5314aa8ee58ddef250be/paper/shifted-covers.tex#L622-L685) [mixed sixth moment](https://github.com/nazeeh111/yang-mills-existence-mass-gap/blob/2b6a78ae7c14ed9453af5314aa8ee58ddef250be/paper/shifted-covers.tex#L254-L390) [Axial thermal bound, main theorem](https://github.com/nazeeh111/yang-mills-existence-mass-gap/blob/2b6a78ae7c14ed9453af5314aa8ee58ddef250be/paper/axial-thermal.tex#L136-L195) [2026-12-19 L418–436](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L418-L436)
found: 2026-12-19
---

## Statement

For periodic Wilson pressure $p$ (log partition function per four-volume) at fixed mesh $a$ and common coupling, time period $t$ with mesh translation vector of first component $v$, spatial periods $L$, even $t/a\ge2,v/a\ge4,L>6v$, one has $p^{\rm sh}(t,\mathbf v;L)\le(1-6v/L)p(v,L,L,L)+(6v/L)p(v/2,t,L,L)$.

## Why it works

Use a positive finite integration rule for polynomial weights. The column transfer $\mathcal R$ shifts $J=v/a$ outstanding labels. After $J$ steps endpoints determine the list history. For $N=L/a$ the mixed sixth moment bounds the trace by $\rho(\mathcal R)^{N-6J}(\operatorname{Tr}[(E^-)^{J/2}]\operatorname{Tr}[(E^+)^{J/2}])^6$ for the two half-strip transfers. Bound the radius on arbitrarily long covers before removing the finite approximation.

## Limits

Dropping a translation upper bounds the shifted trace only. A density result can hide a single state.

## Tried on

- Yang–Mills mass gap (2026-12-19): Failed as a direct one-box inference. An extra level at $1/L$ adds at most $\log 2/L^3$ to log trace density but contributes $2\log(1+e^{-1/2})-\log(1+e^{-1})>0.01$ at $t=L/2$. The reported axial estimate $O(t^{-1/24})$ under short-period control yields only $O(e^{1/25})$ log count density below energy density $e$.
