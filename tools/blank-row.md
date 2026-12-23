---
name: Sorting a regular table through a blank row
does: Connect compactly represented regular tables by swaps while keeping every intermediate function small.
use_when: A reconfiguration proof needs short descriptions of states but allows an exponentially long path.
kind: construction
field: Circuit complexity
status: proved
checked: CHECKED by Codex by tracing a partial fiber before and after a single swap.
source: [128 · regular tables, steps 1–3](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000128-lossy-tdf-from-io-szk/tex/sorting.tex#L57-L97)
found: 2026-12-22
---

## Statement

**PROVED** for regularity a power of two. Consider a data row indexed by $v$-bit words containing $f(w)$ and a second row of the same length containing only $\bot$. Each value in the image of $f$ occurs exactly $2^j$ times, $0\le j\le v$. The output alphabet has unused distinct labels $L_r$ for $0\le r<2^{v-j}$ disjoint from the data and $\bot$. Suppose $f$ has circuit size $s$, labels can be formed in size $s_L$, and output words have length $b$. Permit swapping two positions and globally exchanging two output symbols. There is a path to a blank data row and a second row $p\mapsto L_{\lfloor p/2^j\rfloor}$, with $2^v$ position swaps and $2^{v-j}$ symbol exchanges. Each state has a circuit of size $O(s+s_L+v+b)$ with hardwired constants. Unchanged rows, if present, must use disjoint data and reserved labels.

## Why it works

**CHECKED.** Order inputs $w_p$ by $(f(w),w)$. On starting a new fiber, exchange its symbol globally with the next unused label. Move its elements one by one into successive blank positions. Immediately before moving $w_p$, the old row keeps $f(w)$ when $f(w)>f(w_p)$, gives the current label when $f(w)=f(w_p)$ and $w\ge w_p$, and is blank elsewhere. The new row is the canonical prefix of length $p$. After moving it change $\ge$ to $>$ and extend that prefix by one. At fiber boundaries the next exchange starts the same invariant. Only $p$ and $w_p$ are needed as advice. Reverse a second such path to connect two regular tables via their common canonical state.

## Limits

No efficient procedure for finding $w_p$ is asserted. A free row and fresh labels are real resources. If variable fiber sizes are allowed, computing the canonical prefix may itself require a large table. The source's assumptions for hiding changes of circuits play no role in this combinatorial lemma.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), failed as a path comparison.** A path through compactly represented gluing patterns would still have exponentially many stages. A cost per swap or lack of spare boundary states kills the idea. It could only help an exact invariance argument.
