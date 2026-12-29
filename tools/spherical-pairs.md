---
name: Compressing spherical pairings to bounded path tests
does: Extracts a bounded family of almost fully paired paths from a spherical diagram of arbitrary size.
use_when: Local exclusion tolerates a fixed fraction of unmatched positions but only boundedly many intervals.
kind: local-to-global
field: Geometric group theory
status: proved
checked: Codex · Checked the Euler charge including disconnected regions and the two discarded-length budgets.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Torsion-Free-Group-Algebra-That-Is-Not-Directly-Finite-October-4-2026/direct-finiteness.pdf §§5–6, paired intervals, extraction and cone criterion. Precursor https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Torsion-Free-Group-Algebra-with-Zero-Divisors-September-23-2026/paper.pdf §§4–5
found: 2026-12-27
---

## Statement

PROVED · Deterministic part. Let a finite graph with distinct outgoing letters at each vertex map by labels to a bouquet, reversing edges inverting letters. Assume girth at least $L\ge3$ and that any nonbacktracking segment can be closed cyclically without erasing letters at a cost of at most $D_0 L$. On disjoint oriented disks in a sphere read nonempty cyclically nonbacktracking loops, except for at most one nonempty nonbacktracking interval from a designated root with endpoints meeting at a marked break. Require an ordinary loop. Pair all positions by disjoint exterior arcs matching inverse letters on **different undirected edges**.

For $0<\varepsilon\le1/4$, choose integral $U\ge\max(3,96D_0/\varepsilon)$, $\eta=\min(1/(32U),\varepsilon/(64U))$, $K=\lceil(2\sqrt2/[(1-\sqrt{2/3})\eta])^2\rceil$, $C=K(U+D_0)$. There is a system of at most $K$ such paths (at most one rooted exception), length $H\in[L,CL]$, with at most $\varepsilon H$ unpaired positions. The other positions match in at most $\lceil192C\rceil$ disjoint interval pairs, reversing order and inverting letters on distinct edges.

Without any spherical arrangement as above, coning each graph component along its label map gives an aspherical finite complex with torsion-free fundamental group. No path from a designated root to a different vertex reads identity there.

## Why it works

Cut lengths above $UL$ into near-equal pieces of length $[UL/3,UL]$, closing each and leaving additions free. Before closing, thicken arcs into bands. With $N$ disks the complementary regions have $\sum(\ell-2\chi)=2N-4$ where $\ell$ counts band sides. A disk monogon can occur only at the break. Repeated-band digons charge degree-one disks. Other than ordinary disk digons the gaps number at most $8N$, since $\ell\le3(\ell-2\chi)$ on the remaining positive-cost regions. Cut bad gaps and indexing and piece boundaries, mirroring cuts across good digons. With $N'$ pieces this gives at most $12N'$ runs or $6N'$ pairs. An inverse self-pair would fix a position or force immediate reversal.

CITED · Recursive Lipton–Tarjan separation deletes at most $\eta N'$ pieces. CHECKED · For original length $H_0$, $N'L\le2H_0$. Deletions lose at most $2\eta U H_0$, closures add at most $3D_0H_0/U$. Hence the remaining clusters have total length at least $15H_0/16$, unpaired count at most $\varepsilon H_0/16$, and at most $12H_0/L$ pairs. Discard excessive unmatched density and excessive interval density ($>192/L$), losing at most $H_0/16$ each. The only possible short cluster has just the exception, costing less than half. A cluster remains.

For the cone implication minimize boundary length of a nontrivial sphere or a disk killing a rooted path. A band traversing the same graph edge at both ends shortens by two. When a sphere splits, cap using the same lifted cone, so the homology classes of the caps' spheres sum to the original in the universal cover. One stays essential. Thus a minimal failure gives the forbidden diagram.

## Limits

One must fix $\varepsilon$ before $K,C$. The closure hypothesis and planarity are substantive. I did not check every piecewise-linear surgery or the random diameter estimate.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, failed for general surfaces. A handle changes the Euler charge and the separator budget. Test families with genus proportional to area before using any planar count on a four-dimensional expansion.
