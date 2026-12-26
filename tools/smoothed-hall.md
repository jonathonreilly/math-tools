---
name: Random extension of short requirements
does: Replace an arbitrary disjunction by a bounded subfamily after sprinkling and transfer all Hall tests simultaneously.
use_when: Constraints are chosen after seeing the source and many vertices demand the same small neighborhood.
kind: local-to-global
field: Random graphs
status: proved
checked: Author of this entry checked the greedy increment, uniform count and two Hall regimes by hand.
source: §3 compression lemma https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Graph-Decompositions-at-the-Integral-Expectation-Threshold-October-5-2026/build/main.tex#L285-L334 | §3 transfer proposition https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Graph-Decompositions-at-the-Integral-Expectation-Threshold-October-5-2026/build/main.tex#L336-L487
found: 2026-12-22
---

## Statement

**PROVED.** Let \(0<r<1\), integer \(s\ge1\), and let \(\mathcal R\) be a nonempty collection of subsets of a finite \(Y\), each of size \(1,\dots,s\). Write \(S\models Q\) when \(S\) contains some member of \(Q\). There exists \(\emptyset\ne Q\subseteq\mathcal R\), \(|Q|\le\lceil2r^{-s}\rceil\), such that for every \(S\models\mathcal R\),
\[
 f_Q(S)=\Pr[S\cup Z\models Q]\ge1/2,\qquad Z\sim{\rm Bern}(r)^Y.
\]

**PROVED.** For all sufficiently large \(n\), uniformly for \(s\le10\log n\), \(r^s\ge n^{-1/100}\), there is a class of graphs of \(G(n,r)\)-probability at least \(1-2^{-75}\) with this property. For any \(|Y|\le n^{2/3}\), every subgraph using only cut edges with at most \(n/8\) active outside vertices of degrees at most \(s\) embeds fixing \(Y\), with probability at least \(1/2\), in \(G(n,1-(1-r)^{32})\). Embeddings need not be induced.

## Why it works

**CHECKED.** Start with no tests. Add \(T\in\mathcal R\) if the current disjunction succeeds conditionally on \(T\subseteq Z\) with probability below \(1/2\). Each addition raises the unconditional probability by more than \(r^s/2\). Conditioning leaves a fresh sample outside \(T\), so monotonicity gives the assertion for every superset of \(T\).

**PROVED.** For \(m=n-|Y|\), let \(x\) be success probability at density \(1-(1-r)^2\). Require every source sum of \(f_Q\) over outside neighborhoods to be at most \(2mx\), and every target count to be at least \(3m[1-(1-x)^{16}]/4\). Sixteen fresh double samples justify the latter mean. **CITED** Hoeffding applies across distinct outside vertices. Log test count is \(O(n^{2/3}\log n+n^{1/100}\log^2 n)\), dominated by the deviation exponent of order at least \(n^{98/100}\).

**CHECKED.** Compress the requirements of any outside group \(U\). Each member contributes at least half, including repeats, so \(|U|\le4mx\). For \(x\le1/16\), target count is at least \(6mx\). Otherwise it exceeds \(n/8\) since \(m\ge n/2\). Every counted image is usable by some vertex in \(U\), as required by Hall.

## Limits

**ARGUED.** The first conclusion is one-sided. A rare disjunction can require exponentially many tests in \(s\). The graph application assumes independent edges and uses a larger target density. The [discrete convexity input](parity-unions.md) is used later for the fixed partition.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — Untested. Compress short triggers of a failed block estimate using auxiliary marks. Check whether forcing a trigger really leaves a fresh product law off its support. Correlated Wilson links do not supply that law directly.
