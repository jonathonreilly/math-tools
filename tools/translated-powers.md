---
name: Recovering a hidden block of power sums by translation
does: Recover all symmetric data of a selected group of roots from endpoint differences after a common shift.
use_when: An involution moves two groups by different amounts and the displacement parameter need not be invertible.
kind: algebraic
field: Cohomological recognition of homogeneous spaces
status: proved
checked: CHECKED by Codex by polynomial expansion before specialization, including a zero-divisor caveat.
source: https://arxiv.org/pdf/2612.40929v1 §159.1 (159.3)–(159.4), Lemma 159.2, p. 644
found: 2026-12-26
---

## Statement

PROVED in the reflection setting. CHECKED abstract version. In a commutative rational algebra take an unordered list $t_1,\ldots,t_m$. A second list $s_i$ is matched so that $s_i+qc=t_i+bc$ on an unknown subset $I$ and $s_i+qc=t_i$ elsewhere, with known $q,b\in\mathbb Q$, $b\ne0$. Given the power sums $P_j$ of $t$, $S_j$ of $s$ (zeroth sums $m$), and the **polynomial** divided differences $D_l=(P_l-S_l)/c$ through order $r+1$, one recovers $B_j=\sum_{i\in I} t_i^j$ through order $r$. If $c$ is a zero divisor the supplied differences must be obtained from these translations by polynomial division before specialization.

## Why it works

CHECKED. Expand $\sum_i((s_i+qc)^l-t_i^l)/c$ using both endpoints. Then
\[
 \sum_{j=1}^l {l\choose j} b^j c^{j-1} B_{l-j}
 =-D_l+\sum_{j=1}^l {l\choose j}q^j c^{j-1}S_{l-j}.
\]
The new unknown has coefficient $lb$. Subtract from $P_j$ for the complement. Newton identities give elementary symmetric functions up to the recovered order. In the paper the common shift cancels the shift of the other group under a reflection. An elementary symmetric polynomial of degree exceeding a candidate block size must vanish on that candidate.

## Limits

One loses one order. Raw endpoints at $c=0$ coincide and cannot determine even the size of the block. The argument recovers symmetric data only. I did not check the exceptional-group case tables.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, no use seen. A center twist multiplies character sectors by phases. It does not implement the two literal translations of the unknown spectral list.
