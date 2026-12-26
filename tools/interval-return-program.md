---
name: Executable first-return words for interval translations
does: Compress all open and closed orbits of a partial interval permutation without visiting each point.
use_when: Long integer intervals translate intact but their iterates interleave.
kind: construction
field: Algorithms and discrete dynamics
status: proved
checked: CHECKED by Codex for direction of compositions, pass offsets and the two-phase estimate
source: https://arxiv.org/pdf/2612.41375 · §§3–5.4, (4)–(9), Theorems 1–2
found: 2026-12-26
---

## Statement

**PROVED.** Take $R\ge1$ translations $[s_i,s_i+\ell_i)\to[d_i,d_i+\ell_i)$ on integer points, $1\le\ell_i\le L$. Sources are pairwise disjoint and destinations are pairwise disjoint. Cross overlaps are allowed. In the word model with addresses, lengths, indices and repetition counts fitting words, the orbits admit a shared program of $P=O(R^2\log(1+L))$ records, built in $O(R\log(1+R)+P)$ operations. Each output group is a starting interval and an offset-dependent cycle word. Marked auxiliary edges split these cycles into the original open paths.

## Why it works

Match destination-only intervals to source-only intervals in order, splitting at original boundaries. This adds $O(R)$ virtual translations of length at most $L$. Pack gaps out of the union. Keep labels in two rows in source and destination order. A label carries the path to first return to the remaining prefix for each offset.

- Equal last labels close a cycle for each offset. Emit and delete. Distinct last labels $a,b$ of equal width concatenate $b$ then $a$, replacing the two by one from the source of $b$ to the image of $a$.
- If source suffix $a$ is longer, append to $b$ the matching tail of $a$, shorten $a$ by the length of $b$, move $b$ just after $a$ in the destination row. For a longer destination suffix reverse the roles, prepend the tail, and splice the source row.
- **CHECKED.** For a fixed winner of length $H$, list the other row's labels after it from right to left. Let $u_j$ be their cumulative lengths, $B$ the total. A full pass restores their order. Batch $q=\lfloor(H-1)/B\rfloor$ passes with one repetition per loser when $q>0$. Winner slices start at $H-u_j-rB$ for $0\le r<q$, appended in increasing $r$ or prepended in reverse traversal order. Shorten by $qB$.

## Limits

**CHECKED.** With phase start/end widths $H_i,h_i$, adjacent strict phases without deletion satisfy $h_i+h_{i+1}\le H_{i+1}$. Hence $\log_2(H_i/h_i)+\log_2(H_{i+1}/h_{i+1})+\log_2(H_{i+1}/H_i)\ge2$. Telescope on chains between deletions. The sum of log lengths pays for all decreases, giving $O(R\log(1+L))$ phases at $O(R)$ records each. Payload execution remains linear in moved volume. No fan-out. I did not verify device scheduling.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. Gauge integration is not an interval permutation.
