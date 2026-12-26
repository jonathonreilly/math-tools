---
name: Cut or identify across a two-edge bridge
does: Sample a uniform proper coloring by randomly breaking degree-two paths or equating their endpoints.
use_when: A one-step constraint forbids states but two steps admit a mixture of a reset and a deterministic relation.
kind: construction
field: Distributed sampling on trees
status: proved
checked: CHECKED by Codex by counting completions for all palette sizes and comparing with a cycle.
source: https://arxiv.org/pdf/2612.40918v1 §4 Fact 4.1, Algorithm 4 and Lemma 4.3, pp. 11–14
found: 2026-12-26
---

## Statement

PROVED for three colors. CHECKED sequential form for any $q\ge3$. To sample a uniform proper $q$-coloring of a finite forest, pick a degree-two vertex $v$ with neighbors $u,w$. Remove $v$ and its edges. Independently with probability $1/(q-1)^2$ identify $u,w$, otherwise leave the two sides separate. Sample the resulting forest uniformly, lift any identification to equal colors, then sample $v$ uniformly among colors used by neither neighbor. Apply recursively, peeling leaves (restore uniformly outside the parent color) and isolated vertices (restore uniformly). Choose operations using the current forest and past choices only.

## Why it works

CHECKED. Let $P=(\mathbf1\mathbf1^T-I)/(q-1)$ and $J=\mathbf1\mathbf1^T/q$. Then $P^2=J+(I-J)/(q-1)^2$. On a tree, conditioning the color at one root leaves uniform transitions $P$ outward, since each descendant subtree has the same count for every root color. After cutting, the two boundary colors are independent uniform. Identifying them gives a common uniform color. Thus the mixture has exactly the two-step law, and conditional on these colors the remaining subtrees have unchanged laws. Equal endpoints have $q-1$ completions for $v$, unequal ones $q-2$. Induct before revealing the next random branch. Conditioning on all break decisions in advance need not give uniformity.

## Limits

An alternative path between the endpoints biases the branch. For a triangle identification is impossible. The sequential check does not establish the parallel round bound. For larger palettes the paper uses a different two-stage grouping for speed.

## Tried on

- Yang–Mills (2026-12-26). CHECKED, useful diagnostic for the periodic trace. For a stationary finite chain with uniform reset $J$ and $P^2=(1-s)J+sI$, a periodic ring with $m$ such factors has trace $1+(q-1)s^m$. The all-copy term has weight $q s^m$, so a small open-chain probability can undercount closed paths by $q$. Kill any proposed Wilson reset estimate without a bound on the trace of the surviving branch as the sector count grows. The algebra works for U(1) too.

- Distributed uniform sampling of maximal independent sets on trees (2026-12-26, question on p. 5), untested. First check whether a path kernel conditioned by attached subtrees still has a common reset component.
