---
name: Deficit sampling against a random reference
does: Improve disjoint candidate lists up to an unknown quantile error while leaving many equally good candidates outside.
use_when: Each column has many good entries but finding all its quantiles would require too many queries.
kind: construction
field: Query complexity and fair division
status: proved
checked: CHECKED by Codex for the conditional progress probability and uniform reference rank.
source: https://arxiv.org/pdf/2612.40953v1 §4 Algorithm 2 and Lemma 14, p. 10, Appendix B p. 24
found: 2026-12-26
---

## Statement

PROVED. Given a real score table $m_{ij}$ with $k$ rows and finitely many columns, at least $\delta k$ entries per column meet an unknown threshold $\theta_j$ from above, $0<\delta\le1$. Let $L_i=\sum_j(m_{ij}-\theta_j)_+$. Draw a uniform reference row $r$ independently of the table, set $z_j=m_{rj}$, and take disjoint nonempty lists of rows, one per column, using at most $\min(\delta k/2,k/20)$ rows in all. Let $u_j$ be each list minimum, $D_j=(z_j-u_j)_+$, $D=\sum D_j$.

Stop at $D=0$. Otherwise sample column $j$ proportional to $D_j$, query a uniform unlisted row there and replace a worst member if strictly improved. After $\lceil400k/\delta\rceil$ attempts, $D\le2L_r$ with probability at least $0.99$ conditional on any reference and starting lists. With probability at least $0.9$ over the reference, every such final collection leaves at least $k/20$ unlisted rows with $L_i\ge L_r$. For costs negate the table and thresholds.

## Why it works

CHECKED. While $D>2L_r$, columns with $D_j>(z_j-\theta_j)_+$ account for over half the deficit. They have $u_j<\theta_j$ and at least $\delta k/2$ eligible unlisted rows. Thus a below-threshold list entry disappears with probability at least $\delta/4$. Their total never increases, nor does $D$. Expected time to cross the target is at most $4k/\delta$, even though the algorithm cannot detect the crossing. Markov gives the deadline. The reference lies outside the first $\lceil k/10\rceil-1$ ranks in decreasing $L$ with probability at least $0.9$. Deleting any $k/20$ rows still leaves the required number.

## Limits

The linear cost counts new score queries, assuming reference and initial lists already evaluated. The target can be loose for a reference with large excess. A nonuniform reference can ruin the second conclusion.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, no proof use. At best this screens candidate tests given a certified density of useful entries. A rare exceptional Wilson configuration need not appear on any such list.
