---
name: Keeping a degree-four obstruction in a smaller chain complex
does: Recover third homology with its extension class and cycle coordinates from a chain contraction and a cocycle.
use_when: The discarded quotient has first homology in degree four and ordinary projection forgets a torsion correction.
kind: algebraic
field: Quandle and group homology
status: proved
checked: Codex checked the long exact sequences and the sign of the transferred correction on boundaries.
source: https://arxiv.org/pdf/2612.40586#page=5 §3.1 (3.2)–(3.4), Corollary 3.2, §4 Proposition 4.2, Example 4.4
found: 2026-12-26
---

## Statement

**PROVED** in the paper's bar complexes, **CHECKED** in the following generality. Let \(U\subset Y\) be integral chain complexes, \(P\) abelian, and \(f:Y_4\to P\) vanish on \(U_4\) and \(dY_5\). Suppose \(H_i(Y/U)=0\) for \(i\le3\) and \(f_*:H_4(Y/U)\to P\) is an isomorphism. Then
\[
 H_3(U)\simeq E=(Z_3Y\oplus P)/\{(dw,f(w)):w\in Y_4\}.
\]
There is an exact sequence \(0\to P/f_*H_4(Y)\to E\to H_3(Y)\to0\). For free abelian \(Y_i\) its extension class maps to \(-[\bar f]\) under the universal coefficient inclusion, with \(\bar f\) projected to this cokernel.

Let chain maps \(I:W\to Y,\ \Psi:Y\to W\) satisfy \(\Psi I=1,\ 1-I\Psi=dH+Hd\). Compute the same quotient with \(W,fI\). A cycle pair \((z,t)\) goes to \((\Psi z,t-fHz)\). In free finite coordinates with \(P=\mathrm{coker}\,R\) use relation columns \((d_4,\widetilde{fI})\) and \((0,R)\) in \(Z_3W\) plus the generators of \(P\).

## Why it works

Adjoin \(P\) in degree three, replace \(d_4\) by \((d_4,f)\), and leave \(d_3\) zero on \(P\). After modding out \(U\), the connecting map in degrees four to three is the assumed isomorphism. Hence the quotient is acyclic in degrees three and four. Before modding out, the same sequence gives the asserted extension. Lifting a relation \(dw\) with zero second coordinate leaves \(-f(w)\). For transfer, \(fHd w=f(w)-fI\Psi w\) since \(fd=0\) in degree five. This sends relations to relations and explains the minus sign.

In §3 the short words give \(U\), the first omitted two-letter classes give \(P=C\otimes C\) for \(C=H_2(U)\), and a cup square reads both factors at the middle cut. Example 4.4 has a projected boundary invisible to \(\Psi\) but with nonzero correction.

## Limits

A vanishing evaluation on four-cycles need not give a split extension. For instance take \(Y_4=Y_3=\mathbb Z,\ d_4=2,\ P=\mathbb Z/2,\ f(1)=1\) in the presentation alone. Then \(E=\mathbb Z/4\). No check of the entire quandle model or the localized splittings.

## Tried on

- Yang–Mills (2026-12-26) — No direct analytic use. ARGUED, untested for a discrete flux complex. First compute the homology of the discarded quotient. Surviving lower classes defeat the replacement. Integral extension data alone control no spectral weights.
