---
name: Nested maximal minimum cuts
does: Enclose every reachable set of small submodular cost in one controlled set and bound the number of exposed terminals.
use_when: Many rooted subgraphs can overlap, yet each touches very few external vertices.
kind: counting
field: Extremal graph theory
status: proved
checked: CHECKED by Codex by rederiving the slack induction and sharp binary-tree example. Upstream Lean not replayed.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000013-pq-vrf/lean/Vrf/Math/Cut/Proof/Nested.lean#L16-L70 farthest, nested, covers | https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000013-pq-vrf/lean/Vrf/Math/Cut/Proof/Network.lean#L105-L141 cut_proof | https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000013-pq-vrf/lean/Vrf/Math/Cut/Main.lean#L11-L51 ordered extensions
found: 2026-12-22
---

## Statement

**PROVED.** On finite ground set \(V\) let \(\delta:2^V\to\mathbb N\) be submodular, \(g(B)\supseteq B\), \(\delta(g(B))\le2\delta(B)\), \(\delta(R)=1\) and \(\delta(B)\ge1\) for \(B\supseteq R\). Call \(X\supseteq R\) reachable if every \(B\supseteq R\) with \(X\not\subseteq B\) has \(X\cap(g(B)\setminus B)\ne\varnothing\). For integer \(k\ge1\), a **single** set of cost at most \(2^{k-1}\) contains every reachable \(X\) of cost at most \(k\).

In a directed graph of finite outdegree, fix a root and finitely many distinct terminals \(v_i\). Suppose each has a finite set \(S_i\) containing the root and no terminal, internally reachable from the root, with at most \(k\) distinct outside out-neighbors including \(v_i\). Then their number is at most \(2^{k-1}\) (sharp anti-isolation). For \(P\) possible roots multiply by \(P\). If only earlier terminals may be inside and no terminal is a root, and \(|S_i|\le T\), multiply again by \(T\).

## Why it works

**CHECKED.** Let \(F(B)\) be an inclusion-maximal minimizer of cost over supersets of \(B\). Every strict superset costs at least one more. Start at \(A_0=F(R)\), then \(A_{j+1}=F(g(A_j))\). Costs are at most \(2^j\). For \(X\not\subseteq A_j\) maintain
\[
 \delta(X\cup A_j)+j+1\le \delta(A_j)+\delta(X).
\]
Initially use submodularity and positivity of the intersection. If \(X\) still escapes at the next step, \((X\cup A_j)\cap A_{j+1}\) strictly contains \(A_j\) by reachability. Submodularity with \(A_{j+1}\) now earns one more unit. At \(j=k-1\) a strict superset would cost more, impossible for \(\delta(X)\le k\).

For the graph, restrict to the finite union of the sets and terminals. Replace each ordinary vertex by a directed list starting with a dummy edge, with one outgoing branch per neighbor toward that neighbor's first vertex. A terminal's first vertex points only to an external sink. Count edges leaving the set including sink edges. This is submodular edge by edge. Add all nonsink successors for \(g\), at most doubling the cost since outdegree is at most two. The root start costs one and some terminal is reachable unless the count is empty. Expand \(S_i\) to its lists plus the first vertex of each outside neighbor. Each such neighbor now costs at most one edge regardless of how many parents named it. The common cover pays a sink edge per terminal. In the ordered case greedily avoid the colors of at most \(T-1\) earlier terminals inside each set, then count by root and color.

## Limits

A binary tree of depth \(k-1\) with a dummy root edge attains equality. Follow a path up to the parent of a terminal, paying one sibling per split and the terminal itself. The common set need not be reachable. Arbitrarily small real cost increments do not provide the integer unit in the induction.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, open.** Count possible exits of a rooted exceptional region. First look for a decomposition with one charge per distinct external block and activity \(u^k\). The crude geometric sum over terminals needs \(2u<1\) and still misses multiplicity of shapes per terminal. A long thin region reaching many endpoints at bounded charged cost without also bounding its graph boundary defeats this use. No Wilson activity estimate is known here.
