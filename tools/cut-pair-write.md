---
name: Writing one directed cut pair with two permutation letters
does: Encode a permutation and a directed graph independently in the left quotients of a cyclic shift.
use_when: A construction needs many independent bits without enlarging the alphabet or changing the net permutation.
kind: construction
field: Automata theory
status: proved
checked: CHECKED by Codex by inverse-prefix multiplication and the cycle completion argument.
source: https://doi.org/10.5281/zenodo.25650310 §§2.2–5.1, Lemmas 4–9 and Prop. 10, pp. 4–7
found: 2026-12-26
---

## Statement

**PROVED.** For $m\ge5$ take states $D=\{0,\ldots,m-1\}$ and one marker $c$, start $c$, final set $\{0\}$. Use letters
$$
a=(0\,1)(2\,3\,4),\qquad b=(c\,0)(1\,2\,\cdots\,m-1).
$$
If $L$ is the accepted language and $S_m$ the number of strongly connected loopless labeled digraphs on $D$, the minimal deterministic automaton for $\{vu:uv\in L\}$ has at least $2\,m!\,S_m$ states.

## Why it works

**CHECKED.** Write $g_{uv}=g_vg_u$. Store at every prefix $u$ of $w$ the pair $(g_u^{-1}c,g_u^{-1}0)$. A rotation accepts iff $g_w$ sends the first entry of some pair to its second. Concatenating a suffix pulls its new pairs back by $g_w^{-1}$ in both coordinates. When $g_w$ fixes $c$, only pairs in $D^2$ can work.

**PROVED.** The words $a,b^2$ fix the marker without adding data pairs. They generate all data permutations this way. Indeed $a^3=(0\,1)$, and $a^2,b^2$ move 1 to every nonzero label while fixing 0. Put $P=2(m-1)$. The identity word $ba^6 b^{P-1}$ writes just $(0,m-1)$ at the odd intermediate powers of $a$. Conjugate by safe words to write any single off-diagonal pair. Concatenate to write any mask $R$ and finish with any safe action $\sigma$.

**CHECKED.** For different actions, append the safe inverse of the first. If both reject, insert before that suffix the write $(\sigma x,\rho x)$ where the actions disagree. For equal actions choose a pair missing from one mask but present in the other. Complete the missing arc to a cycle of missing arcs by strong connectivity of the complement. Use that cycle and fix the rest as final action. A second copy appends $b$ to each prefix. Two flagged words reset by $b^{P-1}$, while an inverse safe suffix rejects an unflagged word and the flagged one accepts by rotating the suffix to the front.

## Limits

A full word moving the marker can match a mixed pair. The simple data-mask rule then fails. I did not replay the small-size enumeration or the source's formalization.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. The proof needs exact inverse actions and an idempotent union of cut records. Averaging a transfer kernel loses the former and summing amplitudes loses the latter.
- Binary cyclic-shift state complexity (2026-12-26) · ARGUED, open for sharper lower bounds. Test whether disconnected missing-arc graphs still give distinguishable quotients after deleting arcs that lie on no directed cycle.
