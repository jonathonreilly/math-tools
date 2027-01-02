---
name: Local parity detectors from sparse cycle representatives
does: Replace a global repeated parity by bounded comparisons using a coloring of representative supports.
use_when: Two commuting families interfere across families and products have redundant presentations.
kind: local-to-global
field: Quantum error correction
status: proved
checked: Codex verified the binary incidence argument and coloring bound. No circuit simulation or threshold proof replay.
source: https://arxiv.org/pdf/2612.37397v1 §III C, Lemma 5, Definition 7 and Appendix A4, Algorithm 1 and (98)–(101), PDF pp. 15–16 and 36–37
found: 2026-12-29
---

## Statement

PROVED · Detector construction of Theorem 15. Work modulo phases with two internally commuting finite lists of Pauli checks \(S,V\). Assume \(L=\prod_{v\in V}v\) commutes with every \(s\in S\). Write \(B_{vs}=1\) for anticommutation, zero otherwise, over \(\mathbb F_2\). Suppose both incidence degrees are at most \(h\ge1\). A basis for products of \(S\) commuting with \(V\) has representatives \(S_c\subset S\) of size at most \(\alpha\ge1\), each check appearing in at most \(\beta\ge1\) representatives.

One can interleave measurements of subsets of \(S\) with full rounds of \(V\) in at most \(1+\alpha\beta h^2\) intervening groups. Every basis product can be read in one group. Across each group, equality of consecutive \(L\) outcomes in an ideal projective experiment is a sum modulo two of comparisons involving at most \(2\alpha h\) section outcomes each. Each section outcome enters at most two of these comparisons.

## Why it works

PROVED · If \(H\) contains the binary Pauli rows for \(S\), choose representatives in \(\ker B/\ker H^T\). Multiplication of checks has kernel \(\ker H^T\), so a sparse basis for all cycles is unnecessary. For each representative mark the union of neighborhoods of its checks. Color representatives so equal colors have disjoint marks. Each marks at most \(\alpha h\) vertices, each vertex is marked at most \(\beta h\) times. Greedy coloring gives the bound. Measure the union of checks of each color between two section rounds.

CHECKED · Every column of \(B\) has even weight by the hypothesis on \(L\). Its support lies wholly in its own mark and misses the others of that color. Thus the section product on each mark commutes with every intervening check. Use singleton comparisons on unmarked vertices. Together these partition the section list. Persistent products commute with all measurements and can themselves be compared using at most \(2\alpha\) outcomes.

## Limits

The claim requires only the listed representatives. If every generator must be scheduled, add any unassigned generators as singleton groups in the coloring **before** coloring, each as a separate object. The same frequency bound holds because each was unused. This last completion is CHECKED here. Bounded incidence follows from bounded check weight times qubit degree. CITED · The paper also uses a distance bound and stochastic fault counting for its threshold. The parity argument alone gives neither.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — A useful falsifier for proposed local tests of a winding observable. If every representative of a winding class needs growing support, the sparse hypothesis fails. No direct estimate of pressure seen.
- ARGUED · Single-shot fault-tolerant measurement with low overhead (2026-12-29) — test the shortest representatives and then congestion. A short representative for each product separately need not bound congestion.
