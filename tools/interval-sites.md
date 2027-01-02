---
name: Signed sites for counting interval orders
does: Turn linear extensions into one squarefree coefficient with a determinant shortcut for parity.
use_when: Every job occupies consecutive cells and precedence is forced exactly by disjointness in order.
kind: counting
field: Enumerative combinatorics
status: proved
checked: CHECKED by hand uniqueness of the record factorization, the parity reduction and private-cell cancellation.
source: https://arxiv.org/pdf/2612.36748v1 §§3–4 pp. 6–10, Theorem 6.1 p. 15 and Theorem 7.1 pp. 16–17
found: 2026-12-29
---

## Statement

PROVED. For labelled intervals $(l_i,h_i]$, $0\le l_i<h_i\le c$ integers, order $i<_{P}j$ iff $h_i\le l_j$. Set $K_k=\{i:l_i<k\le h_i\}$, $F_k=K_k\cap K_{k+1}$, $Z_S=\sum_{i\in S}z_i$. The number of linear extensions is
$$e(P)=[z_1\cdots z_n]\frac{\prod_{k=1}^{c-1}(1-Z_{F_k})}{\prod_{k=1}^c(1-Z_{K_k})}.$$
With $M$ the element-by-site incidence matrix of all $K_k,F_k$ one has $e(P)\equiv\det(MM^T)\pmod 2$.

## Why it works

CHECKED. Read an extension left to right. A strict record left endpoint opens block $k=l_i+1$. Until the next record all letters are in $K_k$ since ending before $k$ would force precedence over the opener. Conversely these block rules imply validity. The geometric series counts lists and the preceding boundary numerator subtracts lists with an illegal first letter. In the signed expansion each cell gets a factorial for its occupancy and each boundary accepts at most one letter with sign minus. Modulo two only injections remain. In characteristic two permanents of square minors equal their squared determinants, so use Cauchy–Binet.

PROVED reuse. To count injections of $d\ge1$ rows with allowed columns $a_i,\ldots,b_i$ among $v$ columns, use intervals $(2a_i-2,2b_i-1]$ and insert $t$ private unit intervals in each odd cell and one in each even cell on $2v-1$ cells. Divide the count by $(t!)^v$. Each even cell's exponent two cancels its two identical neighboring boundary factors. Each odd cell contributes rising factorial $(t+1)^{\overline{\lambda}}$ for occupancy $\lambda$ of rows. Interpolate in $y=t+1$ at $1,\ldots,d$ and 0 (value 0). At $y=-1$ only injections survive with sign $(-1)^d$.

## Limits

ARGUED. The coefficient need not be easy over the integers. Keep labelled copies distinct or restore multiplicity factorials. No numerical tables checked.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED no use seen. The determinant only retains parity and cannot bound a positive real partition sum.
