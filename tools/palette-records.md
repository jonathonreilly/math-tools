---
name: Weighted coloring by recording omitted vertices
does: Convert incompatible partial colorings into clique or odd-cycle weight certificates in one fixed graph.
use_when: A critical graph has many color groups that occur just once per color around the missing vertex.
kind: local-to-global
field: Graph coloring
status: proved
checked: CHECKED the exchange, transfer, two replacement arguments and weighted count by hand.
source: https://arxiv.org/pdf/2612.39835v1 §§3–5, Lemmas 3.1–3.2 and 4.4, Theorem 4.1, (5.1), Corollaries 5.1 and 5.3
found: 2026-12-26
---

## Statement

PROVED. Fix a finite simple graph $G$, integer $N\ge2$ and $s=3$ or $2$. Require $w(v)=N+\lfloor N/s\rfloor-d_G(v)>0$ for every vertex. Write $\mu(L)=\sum_{v\in L}1/w(v)$. Either applicable test implies $\chi(G)\le N$.

* Triples. Every clique $L$ satisfies $\mu(L)\le3$.
* Pairs. For every induced odd cycle $W$ and $W\subseteq L\subseteq V(G)$ admitting a map $p:L\to W$ fixing $W$, preserving the closed trace $N[y]\cap W=N[p(y)]\cap W$ and satisfying $p(x)\in N[p(y)]\Rightarrow x\in N[y]$, require $\mu(L)\le |W|-1$.

In particular triples give $\chi(G)\le\max_v\lceil3(d_G(v)+\lceil\omega(v)/3\rceil)/4\rceil$, where $\omega(v)$ is the largest clique through $v$ (empty maximum zero).

## Why it works

Suppose a vertex-minimal induced obstruction $F$ exists. Color all but one vertex $x$. Group colors by $s$ with unused remainder, reserve one per full group and minimize first total reserved use, then internal edges of full groups. Every color occurs at $x$, so at least $w(x)$ groups have just $s$ neighbors. In each such group interchange $x$ with a neighbor $z$. The internal edge change $s-d_J(z)$ in the part $J$ with $x$ adjoined is nonpositive by criticality and nonnegative by minimality. Walk along paths. The resulting component is regular and not $s$-colorable, hence an odd cycle or, by Brooks for triples, $K_4$.

Removing the omission leaves a balanced component (equal color counts), called a cell. Label by original occupants. Starting with one record, whenever a tight group targets a still unused label $A$ at omission $b$, branch from that record to omit each $a\in A$ separately. Select a label only once globally. Then $R$, the set of omissions, has size $1+\sum|A|$. In any record the occupants of each selected label are $W_A=A\cup\{b\}$ minus one member. Let $L_A$ consist of the omissions targeting that label.

CHECKED key step. A colored vertex in a balanced cell with all its neighbors in another group in balanced cells must see every color in **one** of those cells. Otherwise permute each to free the same nonreserved color, put the vertex in its own reserved color and move it, contradicting minimality. For $y\in L_A\setminus W_A$, passing from its own record to any other keeps at least $s-1$ contacts under $A$, forcing $y$ into a different group. Other cells in the target group gain at most one contact each. The transfer argument forces at least $s$ under $A$, even after one further exchange there. Regularity on the common occupants gives equal adjacencies for $y$ and the missing representative. Omit one contact to force adjacency to that representative. Finally in the record of another outsider whose representative meets its own, exchange that outsider for a contact. The same argument forces the two outsiders to meet. This proves the lifting condition.

Each row of the omission versus target matrix contributes at least one with weights $1/w(y)$. Each column contributes at most $|A|$ by the relevant test, contradicting the extra initial row.

## Limits

Closed traces alone do not force adjacency between outsiders. Nonpositive weights invalidate the argument. Pairs require checking enlarged cycles, not just the cycles themselves. I did not independently certify all extremal hypergraph cases.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED. No direct gap use. A finite defect allocation could use this count only with exact weight-preserving exchanges and uniformly bounded rounding loss. Generic Wilson moves change action continuously.
- Reed’s chromatic number conjecture (2026-12-26) — ARGUED. Test mixed groups against blow-ups of a five-cycle. The pair and triple criteria lose in different regimes. The half coefficient remains outside these tests.
