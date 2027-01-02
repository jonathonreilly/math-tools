---
name: Moving silent measurement faults to the endpoints
does: Replace a constant faulty syndrome record by clean rounds at no increase in total weight.
use_when: Intermediate errors matter only through a constant record and the net error across a block.
kind: comparison
field: Quantum error correction
status: proved
checked: Codex checked the cheapest round, double payment and boundary identities.
source: https://arxiv.org/pdf/2612.37575v1 Appendix C, pp. 35–36, Lemma 12, (C40)–(C51)
found: 2026-12-31
---

## Statement

PROVED cleaning step. Work over binary strings with addition modulo two. Data are pairs of strings with weight the number of occupied positions in their union. Let $H$ apply one linear syndrome map separately to each component, with output weight the sum of both record weights. Suppose for each component map and each attainable syndrome of weight $v$ with $Rv\le d-1$ there is a lift of weight at most $Rv/2$. Here $R,d\ge1$ are integers. With initial data $P$, changes $E_1,\dots,E_{R+1}$ and record errors $m_i$ suppose
$$H(P+\sum_{k\le i} E_k)+m_i=s\in\mathrm{im}\,H,\quad 1\le i\le R,\qquad M=\sum_i |m_i|<d.$$
One can use just two changes $E'_1,E'_{R+1}$, with no record errors, producing the same records and net change, of combined weight at most $\sum_k|E_k|+M$.

## Why it works

CHECKED. Choose a lightest record error $m_j$. It is attainable and $R|m_j|\le M$. Combining the two lifts gives $HQ=m_j$, $2|Q|\le M$. Put the first $j$ changes plus $Q$ at the start and all remaining changes plus $Q$ at the end. The recorded syndrome is now constant and correct, the two copies of $Q$ cancel, and triangle inequality pays for both.

## Limits

Constant records alone do not ensure attainability. The paper uses complete metachecks for that step. Finding the required lift efficiently is a separate problem. I did not verify the circuit noise model.

## Tried on

- Yang–Mills (2026-12-31). ARGUED, no direct use. The two copies cancel by binary addition. Ordered noncommuting increments along a slab would need different control.
- Single-shot quantum error correction (2026-12-31). PROVED use for comparing histories with the same record. Test whether the least nonzero syndrome already violates the required lifting ratio.
