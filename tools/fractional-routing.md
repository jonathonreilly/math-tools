---
name: Coherent routing from a fractional cover
does: Turn uniform branch coverage into a guaranteed ideal-channel component.
use_when: Different schedules implement a unitary on overlapping control subspaces and the schedule may leak branch information.
kind: construction
field: Quantum information
status: proved
checked: Codex checked the common environment and Kraus rotation by hand. The adaptive query lower bound was not fully audited.
source: https://arxiv.org/pdf/2612.36602v1 Theorems 1–2 pp. 2–3, Appendix A p. 5 and Supplement S1
found: 2026-12-28
---

## Statement

PROVED. Let each orthogonal control branch request a permutation of the same \(n\) unknown \(d\)-dimensional unitary gates. Write \(W\) for the desired controlled product. For words of length at most \(m\) let \(q\) be the largest, over probability distributions on words, of the smallest probability any requested permutation is a subsequence. There is an input-measurement-dependent classical schedule with worst-case half-diamond error at most \(1-q\). A schedule drawn independently before input achieves at most \(1-q^2\). Arbitrary gate-independent operations and auxiliary registers are allowed and all calls count.

## Why it works

Within a covered group, swap the target out to a dedicated dummy register before each unused call and back afterwards. Label \(i\) used \(m_i\) times leaves its dummy in \(U_i^{m_i-1}|0\rangle\) independently of the branch. Thin the covered branches of an optimal word distribution independently with probabilities \(q/c_r\) where \(c_r\) is the coverage of branch \(r\). The resulting group projectors and weights satisfy \(\sum_a\lambda_a P_a=qI\). For \(q>0\) measure with \(\sqrt{\lambda_a/q}P_a\) and route. CHECKED a unitary mixing of Kraus operators with first row \((\sqrt{\lambda_a})_a\) extracts \(\sqrt q W\), hence channel weight \(q\). Preselection and a yes/no projection instead give successful operators \(\sqrt{\lambda_a}WP_a\), extracting \(qW\) and weight \(q^2\).

## Limits

Zero coverage gives only the trivial bound. Unequal gate multiplicities can leave the branch in the environment. The result is an upper bound in all dimensions. The dimension-dependent converses use separate random-permutation tests.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED use the coverage idea on pairs of transfer eigenvectors. One-vector coverage fails already for coordinate lines on two states. See [the separate operator test](wedge-cover.md). No gate simulation is needed.
