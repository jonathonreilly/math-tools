---
name: Simultaneous prefix refinements in perfect-set fusion
does: Refine two branches to disjoint continuous images while preserving every prescribed common projection in a finite family.
use_when: A fusion must separate names on different branches without losing agreement on earlier coordinates.
kind: logic
field: Set theory
status: proved
checked: Codex checked the nested-prefix identity and the matched-pair contradiction. Morass construction and global forcing proof not fully checked.
source: https://arxiv.org/pdf/2612.37457v1 Proposition 5.4 (Q5–Q6), Theorem 6.12 and Appendix B, Lemmas B.5–B.6 and last refinement case, PDF pp. 13, 23–25 and 31–37
found: 2026-12-29
---

## Statement

PROVED · Local refinement step, with the closure assumptions explicit. Let \(X=(2^\omega)^\theta\) for a countable ordinal \(\theta\), \(\pi_\nu\) restriction to coordinates below \(\nu\). Use nonempty compact conditions closed under nonempty clopen restrictions and under \(E\cap\pi_\nu^{-1}\pi_\nu[P]\) when \(\pi_\nu[P]\subseteq\pi_\nu[E]\). Assume projections of relative clopens are relatively open in the projected condition. For each condition and \(j<\theta\), some two members agree below \(j\) but differ at \(j\).

A finite list \(E_a\) has prescribed agreements \(\pi_{\Gamma(a,b)}E_a=\pi_{\Gamma(a,b)}E_b\), with symmetric \(\Gamma\le\theta\), diagonal \(\theta\), strictly smaller off diagonal, and \(\Gamma(a,b)\ge\min(\Gamma(a,c),\Gamma(c,b))\). Fix \(E_a\subseteq r_0\subseteq r_1,\ E_b\subseteq r_1\) and continuous \(f_0,f_1:X\to2^\omega\). Suppose on \(r_1\) equality of \(f_1\)-values is equivalent to equality on coordinates \(I\subseteq\theta\), and \(f_0,f_1\) agree identically on no condition inside \(r_0\). There is a componentwise refinement maintaining all agreements with \(f_0[E'_a]\cap f_1[E'_b]=\varnothing\).

## Why it works

CHECKED · Set \(\mu=\Gamma(a,b)\). If all pairs matching below \(\mu\) gave equal outputs, two members of \(E_b\) sharing this prefix would have the same \(f_1\) by comparison with a common member of \(E_a\). Coordinate freedom forces \(I\subseteq\mu\). Matching each \(x\in E_a\) back to \(E_b\) would now give \(f_0(x)=f_1(x)\). Contradiction. Use continuity at a disagreeing matched pair and restrict to clopen neighborhoods with disjoint images. Restrict both projected neighborhoods to a common relative clopen about the shared prefix. If \(a=b\), restrict once about the single point.

PROVED · To propagate a prescribed \(P\subseteq E_a\), intersect each \(E_c\) with the pullback of \(\pi_{\Gamma(c,a)}P\). For any two indices, either their agreement is below both new cuts, or the cuts are equal and shorter than that agreement by the minimum inequality. Thus both projections change identically. Apply twice for a matched pair. Subsequent shrinking preserves separation.

## Limits

This is a finite step. Countable iteration needs fusion with shrinking diameters and retained splitting. In the paper the construction enforces separation across different names at a common stage, which makes a noncanonical name fail the universal stage test. Disagreement somewhere alone does not give disjoint ranges.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — No use seen. Equality of all prefix images is much stronger than control of marginal laws.
- ARGUED · Definable degree transversals in forcing extensions (2026-12-29) — isolate the coordinate freedom and continuous reading hypotheses before changing the forcing. The source uses this for Abraham's question.
