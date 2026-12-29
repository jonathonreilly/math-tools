---
name: Testing a uniform seam comparison with opposite central plaquettes
does: Forces an area cost with gauge-invariant fields and computes its leading coefficient for a periodic SU(2) seam.
use_when: A surgery argument needs a pressure comparison uniform over separate boundary fields.
kind: counterexample
field: Lattice gauge theory
status: claimed
checked: Codex derived the Wilson calculation by hand and kernel-checked the signed cube bound and sharpness in work/Seam.lean.
source: https://doi.org/10.5281/zenodo.25648073 §9.2, Assumption 9.2, p. 9 motivates the test. The Wilson calculation is a separate application here.
found: 2026-12-26
---

## Statement

CHECKED here. Take two disjoint periodic \(D^4\) lattices, \(D\ge4\) even, \(V=D^3,\ \beta\ge1\). Use normalized Haar links and action \(\beta\sum_p(1-h(U_p))\), one term per geometric plaquette, \(h(U)=\operatorname{Re}\operatorname{Tr}(U)/2\) in the fundamental representation of \(\mathrm{SU}(2)\). Compare two closings in time. The old one closes each copy to itself. The new one connects the last slice of each to the first of the other, producing a single time circle of length \(2D\). Keep the same labels on the slices in both integrals.

On the first and last spatial slices of copy A add \(\tau\sum_{p\ {\rm spatial}}(1-h(U_p))\) per slice. On those of B use \(\tau\sum_{p\ {\rm spatial}}(1+h(U_p))\). The four fields are separate and gauge invariant. For \(H_\tau=\log Z_{{\rm old},\tau}-\log Z_{{\rm new},\tau}\),
\[
 \limsup_{\tau\to\infty}\left|\frac{H_\tau}{2\beta V}-(3-\sqrt3)\right|
 \le \frac6D+\frac{6+\log(100\beta^3)}{\beta}.
\]
Thus along even \(D\to\infty,\ \beta\to\infty\) one can choose finite strengths giving a cost asymptotic to \(2(3-\sqrt3)\beta D^3\).

## Why it works

CHECKED by hand. Integrate the closing time links \(g_x\) first. For two spatial link fields \(P,Q\), one seam contributes
\[
 K(P,Q)=\int e^{-\beta E}\prod_x dg_x,\qquad
 E=\sum_x\sum_{i=1}^3
 [1-h(P_i(x)g_{x+e_i}Q_i(x)^\dagger g_x^\dagger)] ,
\]
where the sum runs over all spatial sites and three positive directions. This kernel is invariant under separate slice gauge changes by changing the \(g_x\). With subscripts \(0,1\) for first and last, \(e^{-H_\tau}\) is the old marginal expectation of
\[
 \frac{K(A_1,B_0)K(B_1,A_0)}{K(A_1,A_0)K(B_1,B_0)} .
\]
At fixed \(D,\beta\) this is an expectation of a positive continuous function on a compact space. The old marginal concentrates on the common zero set of the added penalties. Indeed outside any neighbourhood the summed penalty has positive minimum \(b\), and the region with penalty \(<b/2\) has positive unperturbed mass. Bounds on the zero set therefore bound the limiting upper and lower expectations.

The set is nonempty. Put \(+I\) on A and \(\eta_i(x) I\) on B, where
\(\eta_i(x)=(-1)^{\sum_{j<i} x_j}\).
Even periodicity gives product \(-I\) around every spatial square of B. For arbitrary pinned slices the same plaquette identities hold because \(h=\pm1\) forces the corresponding centre element. Multiplying B by \(\eta\) makes it flat. On the box with wrap edges deleted, flat links are pure gauge by path independence around squares. Thus all nonwrapping links can be brought to the displayed patterns. The \(3D^2\) wrap edges cost at most \(6D^2\) extra energy, without a condition on global holonomies.

For matched patterns the minimum is zero, using constant time links. For opposite patterns, identify unit quaternions with \(S^3\), so \(h(g'g^\dagger)=g'\cdot g\). Order each cube by the coordinate parity of its vertices, even \(000,110,101,011\), odd \(100,010,001,111\). The twelve signed products have sum \(\langle X,CY\rangle_F\), where rows of \(X,Y\) are the corresponding spins and
\[
 C=\begin{pmatrix}1&1&1&0\\-1&1&0&1\\-1&0&1&-1\\0&-1&1&1\end{pmatrix},
 \qquad C^TC=CC^T=3I .
\]
The score is at most \(4\sqrt3\) by Cauchy–Schwarz. Equality holds for \(X=I,\ Y=C^T/\sqrt3\). This parity assignment works on every cube at once for the displayed patterns. For arbitrary pinned fields even a wrap cube admits its own flat gauge, giving the same lower bound on its energy. Each edge belongs to four cubes. Thus the ideal mixed energy is \((3-\sqrt3)V\). The parity trial on the cut box supplies the upper bound with the wrap cost.

CHECKED in Lean for the local algebra only. The file stores the four component columns, expands the sum of squares of \(\sqrt3 X-CY\), and verifies the unit conditions and equality witness. The group reduction, cube summation and integration are hand arguments.

Write \(E_0=0\) or \((3-\sqrt3)V\) according to the pairing. Restrict every spin to angle \(1/\beta\) of the trial. The trace changes by at most \(2/\beta\) per edge by the triangle inequality. Normalized cap mass is \((2/\pi)\int_0^{1/\beta}\sin^2 t\,dt\ge 8/(3\pi^3\beta^3)\ge1/(100\beta^3)\). Consequently
\[
 -6\beta D^2-V(6+\log(100\beta^3))
 \le \log K+\beta E_0\le0.
\]
Two errors on each side enter the log ratio with opposite signs, hence at most twice this error magnitude. Apply the concentration argument to the ratio before taking its logarithm.

## Limits

ARGUED. This tests a proposed Wilson analogue of the all-fields premise. The paper verifies its own premise using a different geometry and operators. Here the fields can select exponentially rare slices. No lower bound on the unperturbed defect follows. The library's seam-frames test concerns errors after recording boundary orbits. The present test attacks the field comparison itself. The same cube lower bound applies to circle-valued spins by embedding them in \(S^3\). Sharpness there does not follow from the quaternion example.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED, failed for a uniform bound allowing these four fields on the closing slices. Opposite central flux gives an area cost already in the first doubling. ARGUED, open for a comparison averaged over physical boundary data or restricted to admissible fields. First check which of the four pinning fields its hypotheses exclude.
