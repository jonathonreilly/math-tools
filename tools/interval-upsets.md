---
name: Bounding recursive interval descriptions with ordered upsets
does: Keep a dynamic program polynomial by removing dependence on the depth of a separator history.
use_when: New predicates are disjoint on the parent, meet a small boundary, and the recursion sometimes reverses direction.
kind: construction
field: Combinatorial optimization
status: proved
checked: CHECKED by Codex for the five-entry bound, paired simplification and global filters. No implementation or independent runtime verification.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-polynomial-time-algorithm-for-three-machine-unit-job-scheduling-September-24-2026/paper.pdf §§2–3 and §§5–8, structural theorem, lists, boundary stability and descriptions.
found: 2026-12-26
---

## Statement

PROVED · On a finite poset \(J\) admitting a full schedule of unit jobs on three identical machines, fix a linear extension. There exists a feasible full schedule with the following recursive structure. Mark one or more whole slots at a node and make each nonempty open gap, including end gaps, a child. The root is all jobs. Every node as a subset of \(J\), and the jobs before each mark **relative to its node**, have Boolean descriptions with fewer than 500 leaves. Allow AND and OR and signed atoms for constants, thresholds in the extension or its reverse, membership in a triple, or membership in its strict or weak predecessor or successor cones. The poset is the transitive order. For a deadline \(T\) reject if \(3T<|J|\), otherwise pad by isolated jobs.

## Why it works

PROVED · At a node \(W=(a,b)\), let \(P,D\) be the cones from [shared-cutoff](shared-cutoff.md), hats adjoining the slot. Sentinels have full inward and empty outward cones. Order a list of global upsets by last membership index, breaking ties by rank. Its union \(Q\) selects \(O=W\cap Q\subset P_b\), with \(W\setminus O\subset D_a\). Require every qualifier at or before \(a\) to belong to \(\widehat P_a\). After **any** feasible internal reordering forbid a feasible exchange of \(x\in W\setminus D_a\) with qualifying \(y\in a\) of larger key. Start with list \((J)\).

Separate \(W\cap P_b\) at a center \(v\), last slot at the root. View either side as a prefix, reversing time, order and ranks on the far side. Normalize the side. In the same direction begin low with \((W\setminus O)\cap P_b\), promote \(O\) in key order, then leave \(W\setminus P_b\) high. In reverse start empty and promote \(W\setminus D_a\) in rank order. Mark final walk positions. Each gap \((a',b')\) shares one cutoff \(S\) between boundaries.

- In the same direction carry the suffix at the first unpromoted old key, trimming only its first entry by a rank suffix. Carry nothing if exhausted. Append \(D_a\setminus P_b\). Prune entries missing the child.
- On reversal reset to \(G\cap\{\mathrm{rank}\ge h\},D_a\), with \(h\) the remaining rank threshold on \(W\setminus D_a\). In the new frame take \(G=D_{a_-}\setminus(\widehat P_a\cup\widehat P_{v_-})\) intersected with the preceding edge's extended old low set. Here \(a_-,v_-\) are the previous parent's left boundary and center in this frame. This covers \(W\setminus D_a\) and excludes jobs through \(a\). The old low set extends by a rank prefix outside the old left successor cone for a switched edge, or by the old right predecessor cone minus its carry for a same-direction edge.

CHECKED · Appended entries are disjoint on the current parent and each surviving entry contains a successor in the actual ending triple. At most three survive, plus at most two starting entries. If a reset's first entry survives with tightened threshold \(k\), its second is untrimmed or empty locally. On the current parent the pair's union reduces to \(D_{a_0}\cup\{\mathrm{rank}\ge k\}\), where \(a_0\) is the reset boundary. This removes the old \(G\) before the next reset.

PROVED · The exchange invariant handles the first step off the exterior boundary. Thereafter internal lexicographic minimality propagates the qualifier condition. Pruning preserves comparisons from an interior job to a remaining qualifier since only the latter can lose last membership. With new union \(Q'\) and global extension \(\widetilde S\) agreeing on the parent, the two global child predicates are
\[
 (Q'\cap P_{b'})\setminus\widehat P_{a'},\qquad
 (D_{a'}\cap P_b\cap\widetilde S)\setminus(\widehat D_{b'}\cup\widehat D_v).
\]
The positive cones in the second formula locate the job in the parent. The source bounds each entry by fewer than 40 leaves, giving at most 406 for the union.

## Limits

Enumerate described sets in increasing size, accepting the empty set. Within each, link compatible splits \((L,Z,R)\) with antichain triple \(Z\) and relatively described \(L\) when \(L\cup Z\subseteq L'\) and the difference has already been accepted. Require accepted starting and ending gaps. Only child sets require global descriptions. This is an existence-based polynomial search with impractical constants. The pruned-list bound is not valid just before pruning.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. A time boundary carries order \(D^3\) links. The distinct-successor argument alone would lose uniformity immediately.
- Fixed-machine precedence scheduling beyond three (2026-12-26) · ARGUED, open here. Replace three by \(m\) in the disjointness count, giving \(m+2\) entries. The full switched induction and algorithm for that model have not been certified here.
