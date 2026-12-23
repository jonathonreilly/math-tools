---
name: Opposite-sided witnesses for a signed resolvent pairing
does: Upper bound signed agreement using two separate upper trials and one lower trial for the difference.
use_when: Approximating an inverse is easier than rigorous two-sided evaluation of all its cross terms.
kind: bound
field: Functional analysis
status: proved
checked: Scan author checked the adjoint, both equality trials and the cheap-field limit
source: [2026-12-22 L419–448](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L419-L448)
found: 2026-12-22
---

## Statement

Let $\mathcal D$ be closed densely defined, $\mathcal L=\mathcal D^*\mathcal D$, $R=\tau(\tau+\mathcal L)^{-1}$ for $\tau>0$. Put $U(f,P)=\|f-\mathcal D^*P\|^2+\tau\|P\|^2$, $L(f,w)=2\Re\langle f,w\rangle-\|w\|^2-\|\mathcal Dw\|^2/\tau$ in the respective domains. Then $2\Re\langle F,RG\rangle\le U(F,P)+U(G,Q)-L(F-G,w)$. For $k$ pairs with summed squared derivative norms at most $BV$ on each side, replacing $R$ by $I$ in their mean pairing adds at most $BV/(k\tau)$.

## Why it works

Complete squares to sandwich $\langle f,Rf\rangle$, with exact trials $w=Rf$, $P=\mathcal D Rf/\tau$. Polarize using the lower estimate for the subtracted term. Use $0\le I-R\le\mathcal L/\tau$ for the remainder.

## Limits

Take the positive part after summing. With $\sum\|P_i\|^2\le CkV$ the upper-side improvement over zero trials is at most $2\sqrt{BCk}V$, too little to absorb order $kV$ agreement.

## Tried on

- Yang–Mills mass gap (2026-12-22): Open. For [star conditioning](star-score.md), $\mathcal D=\beta^{-1/2}\nabla$, $B=48$, $\tau=(1+\log k)^2/k$. Try the same small span for the difference. The weighted adjoint adds $-\sum P_p\cdot E[w_p+w'_p|g,O]$ to the scaled Gaussian adjoint. A summable relative remainder is missing.
