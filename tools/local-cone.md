---
name: Comparing two correction terms by one surviving cycle
does: Turn a homotopy intertwiner nonzero on a localized tower into monotonicity for both cone levels.
use_when: A map may lose torsion information but localization leaves just one graded tower.
kind: comparison
field: Involutive Heegaard Floer homology
status: proved
checked: CHECKED by Codex. Checked the corrected cone map and the two inequalities by the localized exact sequence.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/involutive-heegaard-floer.html — §§2–3, HM 6.21–23, §§6–7, HM 5.20–26 and 5.30–35
found: 2026-12-28
---

## Statement

PROVED in the paper's minus theory with CITED naturality and cobordism constructions. CHECKED algebraic version. Let $C$ be a finite free rationally graded complex over $R=\mathbb F_2[U]$, $|U|=-2$, $|\partial|=-1$, with degree-zero chain map $i$, $i^2\simeq1$. Assume $H(C)[U^{-1}]$ is graded free of rank one over $A=\mathbb F_2[U,U^{-1}]$. Use consistent absolute gradings. Form
$$D=C\oplus QC,\qquad d(x+Qy)=\partial x+Q(\partial y+x+i x),\quad |Q|=-1,\quad Q^2=0.$$
Write $L=H(D)[U^{-1}]$. Let $d_0$ be the greatest degree of a homogeneous class of $H(C)$ surviving localization. In $H(D)$ take the greatest degree surviving outside $QL$ for $d_-$, and one plus the greatest degree surviving nontrivially in $QL$ for $d_+$. Then $d_-\le d_0\le d_+$. The source shifts all three degrees by the same normalization within a complex.

For two such complexes with shifts incorporated, let $F:C\to C'$ be a degree-zero chain map, $Fi+i'F=\partial'h+h\partial$ with $h$ of degree one. If some cycle maps to a class killed by no $U^k$, each of the three levels can only increase. Two such maps in opposite directions force equality.

## Why it works

CHECKED. After localization $i_*=1$ since a degree-zero involution of the single tower acts by the only nonzero scalar. The exact sequence of $QC\to D\to C$ now has zero connecting map. Projection induces $L/QL\simeq H(C)[U^{-1}]$, and multiplication by $Q$ identifies this quotient with the included shifted tower. Projecting a lower witness and including an ordinary witness give the inequalities. Clearing denominators supplies witnesses, and finite generation bounds degrees above.

The actual cone map is $x+Qy\mapsto Fx+Q(Fy+hx)$. The homotopy equation cancels the defect in its chain identity. A nonzero homogeneous map of single localized towers is multiplication by a Laurent unit in graded bases. Thus both the quotient and submodule maps preserve nonzero witnesses.

## Limits

A single surviving cycle does not control a second independent tower. The degree of the homotopy matters. I did not verify the surgery maps or their grading shifts.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No direct use seen. Localization deliberately discards sectors that could contribute positive spectral weight.
