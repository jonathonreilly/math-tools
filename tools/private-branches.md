---
name: Independent branches beyond the girth scale
does: Discard only linearly many incidences so that the remaining deleted-clause neighborhoods are disjoint.
use_when: Individual neighborhoods are trees but a whole polynomial-size family may contain cycles.
kind: local-to-global
field: Hypergraph theory
status: proved
checked: CHECKED by Codex by counting attachments to the original incidence graph and absorbing the path cost.
source: https://github.com/llopez-s/erdos-1029-ramsey/blob/af96087cedac770611741944c16419e194486856/sparse.pdf §4, Lemma 7 and (14)–(15), p. 8
found: 2026-12-28
---

## Statement

PROVED. In a finite clause-variable incidence graph with clause sizes at most $8w$, girth greater than $g$, $w\to\infty$, $g/\log w\to\infty$ and integer $R\ge1$ with $R\log w=o(g)$, take any connected family of $t\le w^9$ clauses (connected through common variables). For large $w$ the repeated occurrences $U=\sum_{v:\,d(v)>0}(d(v)-1)$ in this family are at most $1.01t$. After discarding $O(t)$ occurrences the remaining variables occur just once each in the family and their radius-$R$ balls in the full graph, each with its own clause deleted, are pairwise disjoint.

## Why it works

A polynomial-size connected subgraph with $h$ nodes after pruning leaves and isolates has cycle rank at most $1+O(h\log w/g)$. Indeed a stationary nonbacktracking walk of length $\lfloor g/3\rfloor$ in the core is determined by its endpoints. Entropy is at most $2\log h$, while each continuation contributes at least $\log(\bar d-1)$ by convexity of $d\log(d-1)$. For the incidence subgraph $X$, $U=t-1+\mathrm{rank}_{cycle}(X)$ and $h\le t+U$. Absorb the small term.
 
Discard all occurrences of repeated variables, at most $2U$. Discard each private variable whose deleted ball reaches another node of $X$, keeping a first path. Among remaining conflicting balls choose a maximal matching, keep a connecting path per pair and discard both endpoints. CHECKED for $l$ paths there are at least $l$ distinct outgoing edges because the starts are distinct. Each connected exterior component has $d\ge2$ attachments, increasing cycle rank by at least $d-1\ge d/2$. Pruned size is at most $t+U+2l+2Rl$. Thus $l/2\le1+O((t+Rl)\log w/g)$, giving $l=O(t)$ even if paths merge.

## Limits

Removing an occurrence means dropping its test. The balls are computed after removing just its parent clause. Disjointness confers independence only for independent underlying inputs. I did not check all subsequent probability estimates.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED the direct graph test fails. Lattice incidence graphs have short cycles at every mesh and no required growing girth.
- Property B (2026-12-28) — PROVED permits independent branch tests for residual clauses in families larger than the girth.
