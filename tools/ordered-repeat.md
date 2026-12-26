---
name: Forced repeats in time-dependent walks
does: Force a repeated vertex from lower bounds on the mass of admissible successors, with an ordered rainbow cycle as a consequence.
use_when: The transition relation changes with the step and the available labels cannot be reused.
kind: counting
field: Extremal combinatorics
status: proved
checked: Reader checked recursion, odd last step, the threshold and shortcut argument
source: https://arxiv.org/pdf/2612.40813 §5, Lemmas 2 and 4, pp. 11–14
found: 2026-12-26
---

## Statement

PROVED. Let $X$ be a finite nonempty set with probability $\mu$, fix $x_0$, and let $L_i(x)\subset X$ be nonempty for every $x$ and $1\le i\le k$. A valid walk satisfies $x_i\in L_i(x_{i-1})$. If every valid length-$k$ walk from $x_0$ has distinct vertices, independent $\mu$-draws for positions $1,\ldots,k$ have
$$\Pr(\mathrm{valid})<(4/k)^k.$$
Thus if all lists have mass at least $4/k$ some valid walk repeats. CHECKED extension. It suffices that $\prod_i\min_x\mu(L_i(x))\ge(4/k)^k$.

For positive weights $w$, total $W$, and any strict ranking of all vertices at each $(x,i)$, one can find a simple directed cycle of length $b\ge1$ with distinct step labels in increasing order after rotation. Each head is first among cycle vertices in its edge's ranking. The union of vertices ranked ahead of these heads has weight $<4bW/k$.

## Why it works

CHECKED. Expose even positions first. Collapsing consecutive pairs gives nonempty lists on $s=\lfloor k/2\rfloor$ steps, and every collapsed walk extends, even with an odd final step. Therefore it too has no repeats. Conditional on extendible even positions the $t=k-s$ odd slots can be filled independently. Their allowed sets must be pairwise disjoint or a repeat is possible. Their masses multiply to at most $t^{-t}$. Induction starting at $k=1$ gives the strict bound since $4^s s^{-s}t^{-t}\le4^k/k^k$ by weighted entropy or AM–GM.

Keep each prefix with preceding mass $<4/k$ under $\mu=w/W$. For $k\le4$ all choices are allowed. Otherwise multiply the conditional lower bounds. A repeat supplies a closed walk. Minimize its nonzero length over starting vertices and subsequences of labels. Skipping a higher-ranked cycle vertex would give a shortcut using the same label, preserving cyclic order. Sum skipped weights. Implement by dynamic programming per start, scanning labels once, skipping or extending from the previous layer, in $O(k|X|^3)$ operations.

## Limits

The draws use one common law. A repeat in some walk says nothing about typical hitting times. The independent filling step breaks for global path restrictions.

## Tried on

- Caccetta–Häggkvist (2026-12-26), CHECKED. Equal lists over time and uniform weights give a cycle of length at most $\lceil4n/d\rceil$ for minimum outdegree $d>0$. The conjectural constant one is beyond this bound. The changing-list version fits rainbow variants.
- Yang–Mills (2026-12-26), ARGUED. A repeat among possible polymer transitions need not carry appreciable signed weight. No direct use.
