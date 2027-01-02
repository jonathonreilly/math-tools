---
name: Joining labelled trees through missing differences
does: Combines bipartite graceful blocks and tests whether allowed cross edges can supply all missing differences while connecting the blocks.
use_when: A graph is built from pieces with consecutive difference spectra and only certain pairs of vertices may be joined.
kind: construction
field: Graph labelling
status: proved
checked: CHECKED by Codex — offsets, necessity for adjacent joins and a forbidden lobster by hand. The arbitrary-edge version below is derived here.
source: https://github.com/wanzhenj1118/open-math-research/blob/cdda60279ba9003b991a6cd76439c31862ac3bdb/GracefulTrees/gemini-4-neon/Lobster/Research.md §§二–四, Lemmas 1–2 and the lobster family
found: 2026-12-26
---

## Statement

PROVED. Take $n\ge1$ disjoint trees in a specified order $0,\ldots,n-1$. Tree $i$ has bipartition $(A_i,B_i)$ of positive sizes $(p_i,q_i)$ and an $\alpha$-labelling. This means a bijection to $0,\ldots,p_i+q_i-1$ taking the low $p_i$ labels on $A_i$, whose absolute edge differences are exactly $1,\ldots,p_i+q_i-1$. Write $a$ for a low vertex's label and $b$ for a high vertex's label minus $p_i$ in its own block. Join a high vertex of each $i<n-1$ to a low vertex of $i+1$ with **equal offsets** $b=a$. The resulting tree has an $\alpha$-labelling.

ARGUED extension. Allow any specified list of candidate edges from a high vertex of one block to a low vertex of a different block, with no constraints on sharing vertices. For the fixed block order and labels, the graph test below is necessary and sufficient to choose $n-1$ candidates giving a tree with the displayed global labelling.

## Why it works

PROVED. Write $P_i=\sum_{j<i}p_j$, $Q_i=\sum_{j<i}q_j$, $N=P_n+Q_n$ and $R_i=N-P_i-Q_i$. Give low vertices of $i$ label $P_i+a$ and high ones label $N-Q_{i+1}+b$. Low intervals run forward, high intervals backward. Internal differences in $i$ increase by $R_{i+1}$ and fill $[R_{i+1}+1,R_i-1]$. Only $R_1,\ldots,R_{n-1}$ are missing. A join from high $i$ to low $j$ gives
$$N-Q_{i+1}-P_j+b-a.$$
For $j=i+1$ this is $R_{i+1}+b-a$. CHECKED. It lies strictly between $R_{i+2}$ and $R_i$, so matching the offsets is also necessary for a join of this type under these labels.

**CHECKED general test.** Color each candidate by its difference, discarding colors outside the missing set. For every subset $S$ of missing colors form the graph on the $n$ block indices using all candidates of colors in $S$, and count components $c(S)$ including isolated blocks. The exact test is
$$n-c(S)\ \ge\ |S|\qquad\text{for every }S.$$
Associate a vector $e_i-e_j$ to an edge between blocks $i,j$. The rank of a collection is the number of vertices minus the number of components, by taking a spanning tree in each component and telescoping along paths. We need one independent representative of each color. Necessity follows.

For sufficiency apply the following proof of the linear form of Rado's theorem. Induct on the number of colors, the cases zero and one immediate. If a nonempty proper subset achieves equality, solve it first. Its representatives span all its vectors. Quotient by that span. For any remaining subset use the rank bound for its union with the tight set to obtain the needed quotient rank. Solve there and lift. Otherwise every nonempty proper subset has a spare dimension. Select any nonzero vector of one color and quotient by its line. The remaining ranks drop by at most one, so induction again applies. The selected $n-1$ vectors form a tree on the blocks and the actual joins supply each missing difference once.

For instance take five single-edge blocks numbered from 0. Allow only the high-to-low pairs $(0,1),(1,2),(1,4),(3,4)$. Their differences are $8,6,4,2$. A join from block 2 to 3 is unavailable and the quotient branches at 1.

## Limits

Only the edge choices vary in this test. Changing the local labels, flipping blocks, or prescribing degrees gives a different problem. The rank test alone need not produce a lobster. For a counterexample to universal $\alpha$-labelling take a center linked to three vertices, each with two leaves. CHECKED. Reflect if necessary so the high side has labels $7,8,9$. The sum of edge differences is $45=3(7+8+9)-21-2c$ so the center has label $c=3$. The differences 1 and 9 force $6$ to join $7$ and $0$ to join $9$. Differences 2 and 8 now force $5$ to join $7$ and $1$ to join $9$. The last leaves 2 and 4 must join 8, repeating differences already at the center. This rules out the specified separation of labels even though ordinary graceful labellings need no such separation.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. The rank test chooses a forest and places no constraint on an omitted cycle's holonomy.
- Bermond's lobster conjecture (2026-12-26) · PROVED family. In block $i$ attach two neighbors $u,v$ and $r_i$ leaves to a center, and $s_i,w_i$ leaves to $u,v$ respectively, all parameters nonnegative integers. Use consecutive low labels on the leaves of $v$, center, leaves of $u$, in that order. Use consecutive high labels on $u$, the center's leaves, $v$. The three groups of differences in increasing order have lengths $s_i,r_i+2,w_i$. The next center has low offset $w_{i+1}$, so $w_{i+1}\le r_i+1$ permits the join. Centers and chosen neighbors form a path within distance two of every vertex. In an interior block with $s_i\ge2$ and $w_{i+1}>0$ there are three disjoint arms of length two and two leaves sharing $u$, excluding caterpillars and perfect matchings. ARGUED. For a prescribed lobster test the local separation obstruction above before seeking feasible joins.
