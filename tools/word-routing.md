---
name: Routing an adjacent swap by a reversal in first occurrences
does: Turn one change of order in row words into an adjacent transposition and a recorded edge.
use_when: Walks occupy distinct columns and an unused column can be reached only across a clean interval of a row.
kind: construction
field: Graph minors and induced subdivisions
status: proved
checked: Codex checked the active-label invariant and the row count in the combinatorial core of Lemma 6.
source: https://arxiv.org/abs/2612.40211 §4 pp. 9–13, Lemma 6, (4) and Figure 3
found: 2026-12-26
---

## Statement

PROVED routing step, CHECKED in word form. Let $n\ge2$, $t\ge2$. Use $2n+t$ ordered words each containing labels $A=(a_1,\ldots,a_n)$, $x,y$, and $B=(b_1,\ldots,b_n)$, possibly with repetition. In first-occurrence order every $A$ precedes both $x,y$, which precede $B$ in its listed order. Before the first occurrence of each $z\in B\cup\{x,y\}$, the last occurrences of $A$ are ordered $a_n,\ldots,a_1$. Some two middle rows $u<v$ among the middle $t$ have $y$ before $x$, then $x$ before $y$ in first-occurrence order.

Initially the $A$ positions hold distinct tokens. Per row skip or move one token from $p$ to an empty $q$. Restrict the word to occupied labels and $q$ and compress runs of identical letters. The move requires adjacent $p,q$ in either order in this reduced word. With a consecutive triple $r,p,q$ there one may also record an edge between the tokens at $r,p$. Then any neighboring pair in $A$ can exchange positions and record its edge while restoring every other token.

## Why it works

CHECKED. Park $a_i$ at $b_{n+1-i}$ for $i=1,\ldots,j-1$ in the first rows. On the last row before the middle, on $u,v$, and on the first row after it use respectively
\[
 a_j\to x,\quad a_{j+1}\to y,\quad x\to a_{j+1},\quad y\to a_j.
\]
Restore the parked tokens in reverse order in the last $j-1$ rows. At each move the smallest active $A$ index is adjacent to the first active auxiliary label, using the last occurrence before that label. For the marked move the preceding different active label is $a_{j+1}$ (if it repeats use its last copy). Reverse a full ordering by $\binom n2$ such swaps to record every pair once.

## Limits

The paper first thins rows and labels to arrange the orders. Failure to find a separated reversal instead leaves a stable ordered set for a different construction. Word adjacency gives graph separation only under the additional metric configuration of §3. I did not check all distances in its construction.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Rerouting disjoint paths does not preserve signed Wilson weights. Test even one switch for a holonomy change before using path counts.
