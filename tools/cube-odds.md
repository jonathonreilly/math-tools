---
name: Reversing conditional face odds by center constraints
does: Forces either sign of association on opposite SU(2) plaquettes by resolving the four side faces of one cube.
use_when: A lattice argument assumes that marginal log odds have a fixed sign under all prescriptions of adjacent holonomies.
kind: counterexample
field: Lattice gauge theory
status: claimed
checked: Codex derived two Haar arguments by hand. Lean 4.37.1 checked the final table and perturbation comparisons.
source: Local derivation in work/transfer.md §4 testing https://arxiv.org/pdf/2612.37337 §11 Lemma 11.2. The paper treats independent sets.
found: 2026-12-29
---

## Statement

CHECKED by hand. On a four-dimensional periodic hypercubic lattice with sides at least three, put normalized Haar measure on SU(2) links and weight by the product of \(\exp[\beta(\operatorname{ReTr}U_p/2-1)]\) over geometric plaquettes, \(0\le\beta<\infty\). For one elementary cube mark bottom and top. Choose four signs \(s_i\) on the side faces. Condition each side by
\[
s_i\operatorname{ReTr}(U_i)/2>1-\delta^2/2,\qquad
0<\delta\le 1/[10000(1+\beta)].
\]
Put \(\sigma=\prod s_i\). In the conditional table of bottom and top trace signs, call the cells with product \(\sigma\) right, the other two wrong. If their masses are \(w,x\) and \(u,v\), respectively, then
\[
16uv\le wx,\qquad uv<wx.
\]
Thus switching one prescribed side sign reverses the strict association. The result survives fixing all links outside the eight horizontal edges, including the four vertical transporters.

CHECKED · sign-only variant. If \(0\le\beta\le 1/10000\), one can replace the caps by the four side signs alone and still conclude \(uv<wx\). This variant asserts only the strict sign.

## Why it works

CHECKED. Identify SU(2) with unit quaternions. Transport top edges \(B_i\) down the vertical links and orient them to follow bottom edges \(A_i\) in the same cyclic order. Hold the relative elements \(C_i=B_i A_i^{-1}\) fixed inside the caps of radius \(\delta\) about \(s_i\). This change preserves product Haar before weighting. The two ordered products then differ by at most \(4\delta\) in chord distance after the center correction. A wrong cell requires the real part \(t\) of \(\prod A_i\) to lie in \([-4\delta,4\delta]\).

Fix \(A_2,A_3,A_4\) and the unit direction of the imaginary part of the bottom product. In the remaining Haar coordinate \(t\), with density proportional to \(\sqrt{1-t^2}\), translate this belt by \(10j\delta\), \(j=1,2,3,4\), and separately by the negatives. Restore \(A_1,B_1\) keeping \(C_1\) fixed. For either sign the four images are disjoint in the corresponding right cell. Throughout \(|t|\le44\delta<1/2\), so the density ratio is at least \(\sqrt3/2\) and either changed link moves at most \(80\delta\). The absolute change of log weight is at most \(12\beta\cdot80\delta<1/10\), since each link belongs to six plaquettes. Every image keeps at least half the belt weight. Integration gives \(w,x\ge2(u+v)\) with \(w,x>0\), implying both claims.

CHECKED · coarse signs. At \(\beta=0\) the four \(s_i C_i\) are independent uniform positive-real hemisphere variables. Conjugating by bottom prefixes preserves their law, hence \(\sigma V\) is four such left increments applied to the Haar bottom product \(U\), where \(V=\prod_i B_i\). Let \(P\) average one increment and take \(g=\operatorname{Re}U,\ f=\operatorname{sgn}g\). The operator is self-adjoint by inversion symmetry, \(Pg=\alpha g\) with \(\alpha=E|g|=4/(3\pi)\) by the Haar density, and \(\|g\|_2^2=1/4\). Both signs are unbiased. Their sign-corrected joint mean is \(\|P^2 f\|_2^2\ge\langle f,P^2 g\rangle^2/\|g\|_2^2=4\alpha^6>1/64\). At most 48 plaquettes meet the eight variable edges. Log oscillation at most \(96\beta\) changes each sign mean and the product mean by at most \(e^{96\beta}-1<1/100\) in the stated range, uniformly before mixing over the exterior. The corrected covariance stays positive. It equals \(4(wx-uv)\).

## Limits

ARGUED. The conditioning has positive measure but can be extremely rare. The proof leaves coarse signs at large coupling and averaged comparisons open. The same central sign mechanism works for circle variables. See [proof and scope](../work/2026-12-23/b19/transfer.md), [Lean table lemma](../work/2026-12-23/b19/Slab.lean) and [perturbation arithmetic](../work/2026-12-23/b19/Veto.lean).

## Tried on

- CHECKED · Yang–Mills (2026-12-29), worked as a rejection test. A fixed relabeling of the two face signs cannot make the conditional odds attractive for both side prescriptions. The [hard-core switch](overlapping-paths.md) would need a different set of tests or control of negative terms on average. No estimate on the full periodic trace follows.
