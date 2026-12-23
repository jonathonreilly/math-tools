---
name: First-contact gluing with a common relay distribution
does: Lower-bound continuation after reaching a set without a loss proportional to its size.
use_when: The first successful contact is selected by the same randomness that must carry the path onward.
kind: local-to-global
field: Percolation
status: proved
checked: Codex checked the complement subtraction and separation steps and kernel-checked a failure for shared switches.
source: https://nitromannitol.github.io/kn1-verification-b80e9/document/kn_summary.pdf Theorems 4.1, 5.2, 6.2 and https://nitromannitol.github.io/site-percolation-7d3f2/ equation (1)
found: 2026-12-22
---

## Statement

**PROVED** Let a finite undirected graph have independent Bernoulli edges, arbitrary probabilities in $[0,1]$, and $C_x$ denote the vertex cluster. Let $F:2^V\to\mathbb R$ be increasing. For $T\subset V\setminus Y$ with each $P(x\nleftrightarrow Y)>0$ for $x\in T$, order $T$ by increasing $m_x=E[F(C_x)\mid x\nleftrightarrow Y]$, breaking ties arbitrarily. With $J_x$ the event that $o$ avoids $Y$ and $x$ is the first vertex of $T$ in $C_o$,
$$E[F(C_o);o\nleftrightarrow Y,\ o\leftrightarrow T]\ge\sum_{x\in T}P(J_x)m_x.$$
For nonempty $A$, put $H=\{o\leftrightarrow A\}$. Every minimizer $a$ of $EF(C_x)$ on $A$ satisfies $E[F(C_a);H]\le E[F(C_o);H]$. There is **one** probability vector $c$ on $A$ such that for every target $b$,
$$\sum_x c_xP(H,x\leftrightarrow b)\le P(H,o\leftrightarrow b).$$
The consequence $P(H,o\leftrightarrow b)\ge P(H)\min_{x\in A}P(x\leftrightarrow b)$ also holds for independent hyperedges, each joining its entire set.

## Why it works

**PROVED** Removing the largest mean first leaves a surplus. The [covariance comparison](cluster-covariance.md) controls its change, with removed vertices entering the ordered list. **CHECKED** To compare with a predetermined minimizer use $Y=\{a\}$ and replace $F(K)$ by $F(K)-E_{V\setminus K}F(C_a)$ for $a\notin K$ (extend increasingly). This is increasing, since deleting more can only shrink the second cluster. Under avoidance its conditional mean at $x$ is $(EF(C_x)-EF(C_a))/P(x\nleftrightarrow a)$ by fresh edges outside $C_x$ and equality on connection. Drop vertices with zero denominator. For simultaneous targets use $F(K)=\sum_{b\in K}y_b$ for every nonnegative $y$. If the target vector were outside the convex hull of the relay vectors plus the positive orthant, a separator would be nonnegative and contradict this test.

## Limits

**CHECKED** Positive association is insufficient. On a square let one independent switch open both horizontal edges and another both vertical ones. Take opposite corners $o,b$ and the two others as $A$. All edges are increasing functions of independent bits. For common probability $p$, continuation is $p^2$ while the proposed lower bound is $(2p-p^2)p$. The deficit is $p^2(1-p)$. One switch here creates two disjoint pairs. Joining all four would change the model. [Lean counts at one half and polynomial identity](../work/anthropic/b01/Relays.lean) · log. No replay of the authors' Lean.

## Tried on

- Yang–Mills (2026-12-22) — CHECKED failure of the association-only route above. ARGUED, open for an exploration leaving independent connected updates. Test a single plaquette switch for disconnected pairings before using a boundary-size-free crossing bound. A separate nonabelian estimate relating crossings to the trace is indispensable.
- Critical percolation (2026-12-22) — PROVED in the cited work. Wire the target, use the minimum only after selecting reliable contacts, obtain slab percolation without raising the density, and contradict critical half-space nonpercolation in the bond argument.
