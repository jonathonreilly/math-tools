---
name: Hilbert–Schmidt insertion budget for positive returns
does: Obtain monotone increments comparable to conditional prediction variance under a changed sampling law.
use_when: A common positive half-transfer factors the joint density of opposite rows.
kind: bound
field: Transfer operators
status: proved
checked: 2511 W14–W20 derived finite bounds, uniform trace input (542) unexamined
source: [Methods L486–537](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L486-L537) and [check C88–95](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L88-L95), [check C150–185](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L150-L185), [check C303–318](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L303-L318)
found: 2026-12-19
---

## Statement

Let $R$ be a positive trace-class integral operator with $\|R\|_{HS}=1$, paired density $|R(x,y)|^2$. Use independent report likelihoods in $[c,C]$ relative to probability references, $c>0$. For product likelihood $G_u$ on a subset $S$ put $\Sigma_u=R^{1/2}G_u R^{1/2}$ using multiplication, $J_S=\int\|\Sigma_u\|_{HS}du$, $F=2\log J_S$, $d\omega=\|\Sigma_u\|_{HS}du/J_S$. Then $0\le F\le2\log\mathrm{Tr}R$. Given both old reports $u$, let $Q$ be the next pair density, $q$ its marginal, $B=\int(Q(v,v)-q(v)^2)dv$. Then $E_\omega B/C^2\le F(S+e)-F(S)\le E_\omega B/c$.

## Why it works

The pair kernel is $\mathrm{Tr}(\Sigma_u\Sigma_{u'})$. Integrate the triangle inequality and the positive trace bound. The ratio of successive $J$ equals $E_\omega\int\sqrt{Q(v,v)}dv$. Rationalizing the excess over one gives the constants. The signed return equals $F-2D(m\|\omega)$ for marginal law $m$.

## Limits

For a copied label $J=\sum\sqrt{\pi_i}$. One atom of mass $1-e^{-V/2}$ and $\lceil e^V\rceil$ equal remaining atoms give $F\sim V/2$ while $-\log\sum\pi_i^2\to0$.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. For $R=T^{b/2}/\sqrt{\mathrm{Tr}T^b}$ the ceiling is $D_{b/2}$. Integrate increments over masks to bound minus log squared affinity by $2EF$. The ceiling can be extensive. Fixed-box equivalence at full retention uses a separate quarter-period trace bound. The check records the failed F repair and closure of that allocation only.
