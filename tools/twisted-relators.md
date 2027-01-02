---
name: Simultaneous character witnesses for relation number
does: Force one relation per torus-type free factor even when ordinary second homology misses them.
use_when: Fox derivative rows contain geometric series that vanish at compatible nontrivial roots.
kind: algebraic
field: Group homology
status: proved
checked: Codex checked the two Fox entries and common character, using asphericity as cited
source: https://arxiv.org/pdf/2612.35539v1 §2, Lemmas 2.1–2.2 and Corollary 2.3
found: 2026-12-26
---

## Statement

PROVED. For $p_j,q_j\ge2$ and $F$ free of finite rank, the minimum number of relators in any presentation of $V=(*_{j=1}^k\langle u_j,v_j\mid u_j^{p_j}=v_j^{q_j}\rangle)*F$ equals $k$.

## Why it works

CHECKED. Use one complex rank-one local system on the whole free product sending $u_j,v_j$ to primitive roots of orders $p_j,q_j$ and $F$ to one. Each boundary has entries $\sum_{a=0}^{p_j-1}u_j^a$ and $-u_j^{p_j}\sum_{a=1}^{q_j}v_j^{-a}$, both zero after evaluation. CITED one-relator asphericity applies since the cyclic two-block word is not a proper power. The wedge is a classifying space, so twisted $H_2$ has dimension $k$. Every presentation complex surjects on that group in degree two since attaching cells of dimension at least three suffices. Its two-chain dimension bounds the number from below. The displayed presentation realizes it.

## Limits

The trivial character gives nonzero rows. Identifying generators between factors may prevent any simultaneous character. I did not reprove asphericity.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct application. Counting independent relations in a presentation does not control their Boltzmann weights.
- Relation gap problem (2026-12-26) · ARGUED. Use the character test as an obstruction to a proposed saving. The twisted boundary factors through the relation module, so the same lower bound can constrain module generators too. It cannot by itself separate their number from the number of normal generators.
