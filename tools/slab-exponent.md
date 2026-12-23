---
name: Scalar sharpness test for a squared slab recursion
does: Extract the precise decay exponent and test the advertised threshold at its own rational constant.
use_when: A folded norm bound is being converted to a spectral cutoff.
kind: counterexample
field: Spectral theory
status: proved
checked: Codex derived the corrected conversion and kernel-checked the rational witness in Review.slab
source: https://github.com/wirkung-research/ym4d-all13/blob/326c0bf008ac64d67ca8c31b33cd79485013601d/paper/Wirkung_4D_Yang_Mills_Existence_And_Mass_Gap_All13_2026.tex §4, TeX lines 675–699, recursion and disputed conclusion
found: 2026-12-22
---

## Statement

CHECKED correction. For a positive self-adjoint contraction $T$ on a reducing subspace, integer $d\ge1$, $0<q<1/2$,
$$
\forall f\quad \|T^d f\|^2\le q(\|f\|^2+\|T^{2d}f\|^2)
\quad\Longleftrightarrow\quad
\|T\|\le\exp\{-\operatorname{arcosh}(1/(2q))/(2d)\}.
$$
The paper claims a stronger implication. The status above is for this corrected lemma.

## Why it works

Functional calculus gives $x^{2d}\le q(1+x^{4d})$ on the spectrum. At $x>0$, put $m=-\log x$ and divide by $x^{2d}$ to get $1\le 2q\cosh(2dm)$. Zero is automatic.

CHECKED strengthened test at the paper's rational ceiling. Take the two-state reversible matrix $P(s,t)=(1+(4/5)st)/2$, $s,t=\pm1$. On centered functions $x=4/5$. Put $d=2,\ q=6(1085/2136)^4$. Even $6q^2<1$, yet $x^4\le q(1+x^8)$ and $x>2q$. The integer check clears the positive denominators in all three inequalities.

## Limits

This falsifies the deduction from the displayed recursion alone. It does not test the Wilson transfer itself. Replacing the left side by a pairing and the last norm by the half-time norm changes the exponent. The source proof archive was not replayed.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. Failed for the claimed exclusion in the supplied all-groups paper. A gap would still follow from an actual uniform full-space recursion with bounded physical thickness and q bounded below one half. A trace estimate also needs multiplicities.
