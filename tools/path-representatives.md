---
name: Finite transversal tests from paths to walks
does: Preserves bounded endpoint hitting constraints on all walks in an uncountably chromatic subgraph.
use_when: Backtracking would make an argument easy but the hypothesis concerns simple paths.
kind: local-to-global
field: Infinitary graph theory
status: proved
checked: Codex checked the disjoint rounds, sign restrictions and asymmetric conflict count.
source: https://github.com/jrusakie/erdos62-partial-results/blob/0b5200b0248a1b2d11d825f7195f7451f7a04df6/diagonal.pdf pp. 2–3, Lemma 4 and Corollary 5 and https://github.com/jrusakie/erdos62-partial-results/blob/0b5200b0248a1b2d11d825f7195f7451f7a04df6/defect.pdf p. 2, Lemmas 3–4
found: 2026-12-26
---

## Statement

**PROVED** Let \(H\) be simple with uncountable chromatic number. At each vertex \(x\) take a finite family \(\mathcal F(x)\) of finite sets and a set \(U(x)\) of at most \(b\) labels, for fixed finite \(b\). If on every simple path of length \(q\ge0\) from \(x\) to \(z\), \(U(z)\) meets all members of \(\mathcal F(x)\), then this holds on all length-\(q\) walks of some still uncountably chromatic subgraph. The same proof works for a fixed word of prescribed directions on oriented edges.

In particular let \(S(x)\subseteq T(x)\) have sizes at most \(k,b\), and suppose each label's occurrence set in \(S\) induces a countably colourable graph. For every odd \(q\ge4kb+1\) some simple path of length \(q\) has \(S(x)\cap T(z)=T(x)\cap S(z)=\varnothing\).

## Why it works

**CHECKED** Any family of finite sets has a finite subfamily testing all transversals of size at most \(b\). Retain one set, then for each of its letters recursively test the sets omitting that letter with budget \(b-1\). Empty families need no test. At each vertex take representatives for the union of predecessor requirements. Mark a supplying predecessor for each. Repeat \(q+1\) times excluding all earlier marks there. Delete the marked edges. They are countably colourable by orientation of finite outdegree, grouping by outdegree and using finite degeneracy and compactness. Deletion cannot leave a countably colourable graph by product colouring. A simple suffix of length \(q-1\) misses a whole round, so prepending that round's predecessors tests all remaining predecessors. Compress their demands at the new start and induct.

**PROVED** Encode a conflict by tagging \(S,T\) with opposite bits at the two ends. On an uncountably chromatic part make the size of \(S\) constant, delete edges equating a sorted position, and retain one pattern of strict comparisons along arrows. If every path conflicts, pass to walks. Take a directed path on \(2N\) vertices, \(N=2kb+1\), by finite pruning. Every opposite parity pair admits a \(q\)-walk by padding. Each label occurs at most \(k\) times among the small sets along this path by strict monotonicity, so at most \(2Nbk<N^2\) opposite pairs conflict.

## Limits

The large sets \(T\) need no fibre condition. Unbounded terminal test sizes invalidate finite compression. The subgraph can lose edges.

## Tried on

- Erdős 62 (2026-12-26) — PROVED use to separate two paths with a common root while preserving their auxiliary vertices.
- Yang–Mills (2026-12-26) — ARGUED no direct use. Finite lattice graphs do not supply the uncountable chromatic hypothesis.
