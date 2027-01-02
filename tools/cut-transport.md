---
name: Transport of internal subsets across a cut
does: Recovers an isomorphism on two sorts from a map on points that preserves columns and a cut.
use_when: The small structure has subsets too large to code by points but a later stage has a cover.
kind: logic
field: Model theory
status: proved
checked: CHECKED by the reader by proving both inclusions of the trace families.
source: https://github.com/elliotglazer/astra-6-3-math/blob/b9573a37ff06921524e682c0bf228411b8c83d29/sequential-tightness/manuscript/sequential-tightness.pdf §6 Lemma 6.2 and §7 pp. 12–13
found: 2026-12-26
---

## Statement

PROVED (abstracted cut lemma). For $i=0,1$ let $A_i\subset B_i$ be induced point structures in a common relational language containing $R$ and let $\mathcal U_i\subseteq\mathcal P(A_i)$ be an extensional second sort with membership. Write $C_i(c)=\{x\in B_i:R(x,c)\}$. Suppose

1. each $C_i(c)\cap A_i$ is in $\mathcal U_i$,
2. each $U\in\mathcal U_i$ extends to $\widehat U\subseteq B_i$ with trace $U$, and there is a set $D_i\supseteq A_i$ in $B_i$ (as a subset) such that every $\widehat U\cap D_i$ so chosen is a column.

Any isomorphism $h:B_1\to B_0$ carrying $A_1$ onto $A_0$ induces a membership-preserving two-sort isomorphism on the small structures. Thus a sentence separating the two expansions forbids such an $h$.

## Why it works

CHECKED. For a code $c$ of the intersection, $h[U]=C_0(hc)\cap A_0$ because the cut maps **onto**. The inverse gives surjectivity, even if different codes have identical traces. In the paper a later internally finite cover supplies $D_i$. Definability of the generating type eliminates later parameters in reverse order to give (1). In a continuous exhaustive chain of countable stages indexed by $\omega_1$ in ZFC, alternate bounds for $h,h^{-1}$ and take their countable supremum to get the cut.

## Limits

External finiteness of the cover is unnecessary. A cut preserved only forwards can add members to the target trace. One still has to construct the trace system and a separating sentence. I did not check the diamond construction or the choice-free replacement of the chain argument. The library's elementary-path-code names elements individually, a different operation.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No use seen. Recovering a membership structure gives no quantitative control of even one matrix element.
