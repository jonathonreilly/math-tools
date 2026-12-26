---
name: Two universal vertices absorb a mod-three boundary
does: Extend a balanced orientation on one side of a bipartite graph after possible local reversals.
use_when: Two vertices on one side meet the entire opposite side and a single zero residue spoils direct completion.
kind: local-to-global
field: Graph flows
status: proved
checked: Codex checked the residue choices and the exceptional three-neighbor argument by hand.
source: https://arxiv.org/pdf/2612.40510#page=15 Lemma 4.5, pp. 15–16, applied in Lemma 4.6
found: 2026-12-26
---

## Statement

**PROVED.** Let a finite simple bipartite graph with parts \(U,W\) have minimum degree at least three. Let distinct \(a,b\in U\) see all of \(W\). Its edges can be oriented with outdegree minus indegree zero modulo three at every vertex. By the flow equivalence (CITED, Lemma 2.1) this gives a nowhere-zero 3-flow.

## Why it works

Delete both hubs. Balance each remaining \(U\)-star independently. Two free edges suffice to realize any residue. The resulting imbalances \(r_w\) sum to zero. At a nonzero \(w\), give both missing edges sign \(r_w\) from \(w\). This balances \(w\) and contributes zero in aggregate at each hub. At the zeros use directed two-edge paths between hubs. Their signs can sum to zero unless there is exactly one path.

**CHECKED.** Suppose every choice leaves exactly one zero \(w\). Reverse a remaining star \(x\) incident to \(w\). Its zero moves to a different neighbor. Degree at least four would allow retaining both zero-producing edge choices and balancing \(x\) with two spare edges. So \(S=N(x)\) has size three. Omit \(x\). In *every* remaining choice the two completions of \(x\) as source or sink must produce equal zero counts. Thus residues \(+1,-1\) occur equally often on \(S\), so its sum is zero. Reversing any other star shows its contribution to \(S\) is zero too. Intersection size one or two is impossible since those signs could be made equal (use a source at degree three). Size three forces all signs equal there. Hence the three residues coincide even after restoring \(x\), contradicting uniqueness.

## Limits

Simplicity makes one edge reversal at a neighbor change its residue. Degree two at a vertex of \(W\) could leave no movable star. The lemma allows changing the interior orientation. It does not solve arbitrary fixed boundary demands. The classification outside this argument was not checked.

## Tried on

- Yang–Mills (2026-12-26) — No direct use. A center-flux analogue for SU(2) fails the first test since the two signs coincide modulo two.
- Tutte's 3-flow conjecture (2026-12-26) — untested as a completion step after contracting flow-flexible pieces. Four-edge-connectivity alone does not supply the two hubs.
