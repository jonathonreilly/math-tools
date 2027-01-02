---
name: Edit prices for binary covering arrays
does: Sandwich the minimum number of changed old cells between clique prices and a weighted colouring cost.
use_when: Old code rows have fixed meanings and pairs of adjacent columns must still realize every binary pattern.
kind: bound
field: Extremal combinatorics
status: proved
checked: Codex derived the general clique bound and counted balanced complement classes independently of the reported Lean checks
source: https://github.com/KamHiggs/price-of-forgetting/blob/7575b4fc57e0d74bf0dd1259113fd537d9998c64/docs/graph-note.pdf pp. 1–3, in particular the palette on p. 3
found: 2026-12-26
---

## Statement

PROVED for the eight-row examples. ARGUED in general on p. 3, with the following CHECKED derivation. Start with four binary rows, two mutually adjacent central jobs joined to all ordinary jobs, and all four bit pairs realized on every required edge. Upgrade to $4+2m$ rows ($m\ge1$) requiring also the edges of a simple graph $H$ on ordinary jobs. Charge one per changed cell of the first four rows. Put $B=\binom{2m}m,\ D=\binom{2m}{m-1},\ Q=\binom{2m+3}{m+1}-2$. Let $c_i$ start with $B$ zeros, followed by $4D$ ones and then twos. For every proper colouring $f:V(H)\to[Q]$ and vertex-disjoint cliques $\mathcal C$ in $H$,
\[
 \sum_{C\in\mathcal C}\sum_{i=1}^{|C|}c_i\le\mathrm{OPT}\le\sum_{v} c_{f(v)}.
\]
Equality holds when the cliques partition the vertices and each sees its initial segment of colours.

## Why it works

CHECKED. Reorder the old rows by central bits and complement columns independently in both tables. Central prefixes are 0011 and 0101, ordinary ones 0110. In a clique, tails of identical prefixes form an antichain (both mixed pairs required), with size at most $B$ by Sperner. Thus at most $B$ are unchanged. To count one-edit jobs more carefully, fix one of four changed positions. A prefix of weight one requires tails pairwise intersecting as well as incomparable. An intersecting antichain on $2m$ points has size at most $D$ (Milner's theorem, proved below). Complement for weight three. Summing the two threshold deficits gives the lower bound.

CHECKED independently. Here is a proof of the intersecting bound. A family with at most one member is immediate. Replace each smallest level below $m$ by its upper shadow until all sets have size at least $m$. Replace each largest level above $m+1$ by its lower shadow. Edge counting shows that neither operation reduces cardinality. The antichain condition is preserved, and lowered sets still intersect every other member by size. In a random cyclic order, let $c$ count starts of length-$m$ intervals from the surviving middle family. Opposite starts conflict, so $c\le m$. The upper shadow contains length-$(m+1)$ intervals at those starts and their predecessors, at least $(m+1)c/m$ starts. Average, using probability $1/\binom{2m}{j}$ for a specified $j$-set at a fixed start. The shadow is at least as large as the middle family and is disjoint from the existing level $m+1$. This proves the bound $D$.

Choose one balanced column per complement pair. Distinct chosen columns exhibit all four pairs. Reserve the two central columns with unchanged prefixes. Orient each remaining pair towards the nearer ordinary prefix. There are $B$ exact and $4D$ distance-one choices. All other pairs have minimum distance two. This realizes the upper bound, even when a colour is reused on nonadjacent jobs.

## Limits

The general price schedule uses the intersecting bound above. At $m=2$ that bound is four. The graph masks and Lean claims were not audited. A five-cycle at $m=1$ defeats clique-only pricing because two free colours cannot cover it.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use identified. The antichain constraint needs discrete pair coverage, absent from Wilson amplitudes.
