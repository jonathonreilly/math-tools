---
name: Gluing extreme directions through zero separators
does: Construct a unit-Fréchet exponent measure from compatible clique measures and read off every charged face.
use_when: Local extreme events may miss entire blocks of a decomposable graph.
kind: local-to-global
field: Multivariate extremes
status: proved
checked: Assistant checked the leaf integral and scaling on a face by hand
source: https://arxiv.org/pdf/2612.36942 Thm 3.1 pp. 7–9, Appendix D pp. 31–38, Prop. 4.6 p. 13
found: 2026-12-29
---

## Statement

PROVED (a convenient version). Take a finite chordal graph, maximal cliques \(C\) in running-intersection order, and separators \(D=C_i\cap\bigcup_{j<i}C_j\) for \(i>1\), with repetitions. Use product measure \(\otimes_i(dx_i+\delta_0)\) on nonnegative coordinates, omitting the global origin. Supply on each clique and nonempty separator a finite mixture of exponent measures on coordinate faces. On a positive face \(J\) each component has a density homogeneous of degree \(-|J|-1\) there and is zero elsewhere. Require total marginal tail \(1/t\) above \(t>0\) at each coordinate, positive density everywhere on each charged face, zero on unused faces and matching projections from every containing clique to each nonzero separator argument. Projection here integrates all remaining coordinates including their atoms.

Extend each density \(f_I\) at the origin by 1. For \(x\ne0\), let \(J=\{i:x_i>0\}\). Set
\[
 f(x)=\frac{\prod_C f_C(x_C)}{\prod_{D\ne\varnothing} f_D(x_D)}
\]
only when \(G[J]\) is connected and all denominator factors are positive. Set it to zero otherwise. This exponent density has the prescribed clique projections. Its charged faces are exactly the connected \(J\) meeting each touched clique in a charged face. The corresponding max-stable CDF is \(\exp(-\int_{x\not\le t} f\,d\mu)\) for positive \(t\).

## Why it works

CHECKED. Root at the clique whose nonzero marginal is wanted. Strip a leaf. For active overlap the leaf integral cancels the separator by consistency. For inactive overlap connectivity forces the entire leaf residual to zero, of atom weight one. A forbidden overlap already has zero parent mass. On a connected face, touched clique nodes form a subtree with one fewer active edge than nodes. Running intersection counts each positive coordinate once after subtraction, so the remaining degree is \(-|J|-1\). On the path 1–2–3 the unguarded quotient would spuriously multiply two one-sided shocks at 2 = 0.

PROVED / CHECKED, tree specialization (4.6). Suppose each edge \(e\) has density \(m_e g_e\) on the two-positive face, where \(g_e\) is a bivariate exponent density with both unit marginal tails, and \((1-m_e)x^{-2}\) on each single-positive axis, \(0\le m_e\le1\). Root at a vertex \(j\) with \(x_j>1\), an event of measure one. The measure of a connected active set \(J\ni j\) is
\[
 \prod_{e\subset J}m_e\prod_{|e\cap J|=1}(1-m_e).
\]
Indeed, given a positive parent value \(x\), integrating its two-positive edge density over the child gives \(m_e x^{-2}\). Dividing by the parent density gives a constant continuation probability \(m_e\), independently across branches. The paper specializes to Hüsler–Reiss edges. This argument uses only the stated marginal normalization.

## Limits

ARGUED. Nonchordal cycles lack this elimination order. Matching just marginal tails on a multi-vertex overlap is insufficient. I did not check the statistical estimation theory or the cited equivalence with the extremal Markov property.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct use. Separate large plaquette clusters can coexist on both sides of an inactive strip. Observing two such clusters with positive limiting joint tail intensity defeats this single-shock ansatz.
