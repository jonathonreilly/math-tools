---
name: Returning a forced inventory to an earlier cut
does: Forces simultaneous incompatible child preferences in every ordering of the integers.
use_when: A proposed avoidance policy changes with time but large outstanding families lose at most one request per arrival.
kind: rigidity
field: Combinatorial number theory
status: proved
checked: CHECKED by Codex — reflected continuations, both minimum cases, anchor counts and growth contradiction
source: https://github.com/Javilop/erdos-195-opposing-fans/blob/432b3c59a817c6be37648162a36207084a4e3ec5/paper.pdf §§2–5 pp. 2–5, especially Lemmas 7–8
found: 2026-12-26
---

## Statement

PROVED. In any bijective listing of $\mathbb Z$ indexed by the naturals, use nodes modulo powers of two $D$ and children modulo $2D$. At a finite cut let a request be a listed pair $a\prec b$ in different children with $c=2b-a,d=3b-2a$ both unlisted on the same ray ($x\ge0$ or $x<0$), $|d|>|c|$. It requests the child of $b$. A fan shares the first or second endpoint and requests one child on one ray. Below any specified node, arbitrarily late, both children of some node have fans of any prescribed size $s\ge1$ on one common ray at one cut, with all $4s$ pending integers distinct.

## Why it works

Suppose the smaller load (maximum fan size) is always at most $k$. A new record with $k+3$ old sibling anchors creates a fan persisting through the next record, so record children $P,N$ stabilize for maxima and minima. If equal, reflection about a late sibling entry must reverse the ordered extrema in all but $2k$ leaves. Changing that entry by $2D$ swaps the two image halves modulo $8D$, contradicting this order (Lemmas 2–4).

In one orientation fix a cut $S$ with all entries of a node $h$ above $-U$ and each leaf modulo $q=2^{24}D$ containing $m=32(k+2)$ anchors in $[0,U]$ and a point $\ge3U$ (Lemma 5). For a split $H$ inside it and cut $C\ge S$, wait until the first $T\ge C$ with right load of $N(H)$ at most $k$. Write $g$ for the maximum in $N(N(H))$ at $T$. A new $z\ge2g-U$ in $P(P(H))$ strictly between the cuts would force $3z-2b$ to precede $z$ for all but $k$ usable $b\in P(N(H))$, $b\le U$, since $2z-b$ is above $g$ in its child. Reverse the pair. CHECKED. The new continuations are $2b-z,4b-3z$, both below $-U$ for old anchors. If a minimum $w\le-U$ already intervened in $P(H)$, use $b=2w-v$ from anchors $v$ of $N(N(H))$ instead. All but $k$ were forced by the arrival of $w$, so both continuations are below $w$. Either case overloads the wrong left child. Thus at most the final entry at $T$ escapes return.

Apply this return to $2y-a$ for successive leaf maxima $y$, choosing anchor residues to double the modulus twice. Nine disjoint height bands in §5 give at least $m/4-2k-2$ points each in every new leaf. Six suffice for $m$ anchors, the ninth supplies the high point. This reproduces the inventory at the same $S$ with modulus multiplied by four and $U'\ge6U$, impossible. Within a fan pending pairs are disjoint, so starting with $3s$ per side allows deletion of conflicts.

## Limits

The conclusion defeats a preferred-child policy. It need not produce a cycle in the required future order. I did not check the additional spacing refinement in Theorem 10.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. The proof requires irreversible growth of a listed set with exact residue ancestry.
- Erdős 195 (2026-12-26) · ARGUED, open. Track overlapping requests to force an actual directed cycle. Disjoint fans alone fail, as the increasing prefix on p. 1 illustrates.
