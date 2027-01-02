---
name: Centering an old forcing by fresh copies above a cut
does: Covers a ground-model tree of partial assignments by few centered families after forcing with its higher-root version.
use_when: The lower tree may have changed cardinals but all subtrees above a regular threshold retain their positions.
kind: logic
field: Set theory
status: proved
checked: CHECKED by Codex — density for a fresh copy, first high nodes, coding of positions and finite unions in the ground model
source: https://github.com/Javilop/erdos-739-chromatic-interpolation/blob/a3692615b178b2be3c3b1d5be5432f0297bf8f57/paper.pdf §4 Definition 7 and Lemmas 8, 10, pp. 4–5
found: 2026-12-26
---

## Statement

PROVED. For an infinite regular $a$ and inaccessible $\ell>a$ define $R(a,\ell)$ as follows. Start at a root labeled $a$. Each node $s$ labeled $b$ has a child $(s,c,i)$ labeled $c$ for each regular $b<c<\ell$ and $i<b$. There are terminal positions $(s,c,i,\xi)$ with values below $c$ for each regular $b\le c<\ell$ and $i,\xi<b$. Nodes have finite depth. A condition is a partial assignment. At each node the number of specified terminals there plus the number of children with any assignment below them must be $<b$. Stronger conditions extend.

Suppose $V\subset W$ is a forcing extension, $m<d<\ell$ infinite regular in $V$, and $W$ preserves the regular cardinals of $V$ in $[d,\ell]$. In $W$ assume $\ell$ Mahlo (inaccessibles stationary below it) and $d^{<d}=d$. If $H$ is $R(d,\ell)^W$-generic over $W$, the poset $R(m,\ell)^V$ in $W[H]$ is a union of $d$ centered families. Centered means each finite subset has a common extension in the original poset.

## Why it works

PROVED. In $W$, unions give closure under descending sequences of length $<d$. To exclude an antichain of length $\ell$, at inaccessible $\alpha<\ell$ restrict the $\alpha$th condition to terminal labels below $\alpha$. Fewer than $\alpha$ positions occur by counting each finite level. Press down a rank bound and then fix the same restriction on a stationary set. Two conditions there, the second index above all labels of the first, agree on overlaps. Together with the root factors collapsing every regular between $d$ and $\ell$ to size $d$, this gives $\ell=d^+$ and $d^{<d}=d$ after forcing. CITED background is the pressing-down lemma and standard chain-condition and closure consequences.

CHECKED. Every old subtree rooted at a regular $b\ge d$ uses unchanged positions. For $b>d$ there are $d$ copies among the new root's children. For $b=d$, partition the root indices $i$ into $d$ sets of size $d$ at each child and terminal type. This also gives $d$ copies using disjoint root indices. Any condition touches $<d$ copies. For each old condition it is dense to include it in some fresh copy. Color by one generic copy containing it. Conditions of that color agree on overlaps and their finite union belongs to $V$.

Below the cut, record all terminals at low nodes, even terminals of high type, and one subtree color at each first high node in use. There are $<d$ entries in the record of a condition by regularity and finite-level counting in $V$. Encode values in $d$ using the collapses. The universe of positions has size at most $\ell\le2^d$. Give positions distinct binary strings of length $d$. For each condition select $<d$ separating bits, one per pair of its recorded positions. Its color consists of the bit set and the value table indexed by restricted strings. There are only $d$ colors. Equal colors force agreement at shared low terminals and simultaneous compatibility at each shared high node. The finite union is legal at every original node.

## Limits

A new generic filter covers individual old conditions via different copies. Putting the entire old poset into one filter would require compatibility in advance. Both the number of low entries and the number of possible tables matter. I did not rederive the projected collapse construction or Radin forcing in later sections.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. Finite compatibility does not give a lower bound on the probability of the common extension.
- Galvin's chromatic interpolation (2026-12-26) · PROVED intermediate use. Combine with [centered-ideal-records](centered-ideal-records.md) only where the cardinal arithmetic for the labels holds. ARGUED. For weaker hypotheses, test first whether high subtree positions change in the intervening extension.
