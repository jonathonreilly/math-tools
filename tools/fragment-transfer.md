---
name: Residue orbits for connected edge partitions
does: Reduce decomposition of a ring to deleting transitions of a modular rotation.
use_when: Long two-terminal blocks force each connected piece to see at most one joining edge.
kind: counterexample
field: Graph decomposition
status: proved
checked: CHECKED by Codex including Lean 4.37.1 certificates for two surviving arcs in Lemma 4.9
source: https://arxiv.org/pdf/2612.40746 §§3–5, Lemmas 4.2–4.9 and Theorem 5.2
found: 2026-12-26
---

## Statement

PROVED with the orbit condition from §5. For $s\ge3$ take $s$ disjoint copies of a finite two-terminal graph $B$ with $L$ edges and terminal distance $\ge s-1$, joining each right terminal to the next left terminal by one edge cyclically. Partition edges into connected sets of size $s$. Form states $0,\ldots,s-1$. Retain $k\to k'$ iff one can remove edge-disjoint connected fragments of sizes $k,s-1-k'$ rooted respectively at the left and right terminal (empty allowed), leaving an internal partition. Only $k'=k+q\bmod s$, $q=s-1-L$, can occur. A partition exists iff some residue class modulo $\gcd(s,q)$ has every outgoing arc retained.

## Why it works

CHECKED. Traversing two joins costs at least $s+1$. Count edges of the unique piece at each join. The remainder gives the congruence, and adjacent fragments glue back to a whole piece. A rotation orbit has length dividing $s$.

PROVED. For two internally disjoint branches of $M\equiv-h\bmod s$ edges each, meeting only at terminals where each branch has degree one, $1\le h<s$, forbid $1\le k\le s-2h-1$. The two positive fragments cut both junctions. They remove only $s-2h$ edges in total whereas each separated branch needs at least $s-h$ removed.

## Limits

CHECKED correction. A proper subgraph of a rotation may still contain a cycle. At $s=6,h=2$, take two copies of $K_{3,3}-xy$ each with edges $ux,yv$ to shared terminals. Then $M=10$ and $q\equiv3$. For $0\to3$ delete both right terminal edges. In each branch set aside $ux$ and the other two edges at $x$, joining the two triples at $u$. Two connected sixes remain. For $3\to0$ delete that left triple on the first branch, both right terminal edges, both edges from the second $y$ to its two other neighbors and one further edge from one such neighbor. Each branch now has a connected six. `work/Checks.lean` verifies both ordered fragment lists and partitions by kernel reduction. Thus Lemma 4.9's unrestricted conclusion fails. For $h=2$ and $3\mid s,\ s\ge9$, the forbidden range contains $1,2,3$, as §5 needs.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · No use seen. Missing a combinatorial arc is much stronger than small transfer weight.
