---
name: "A trace defect from symmetry averages and squared minors"
does: "A contraction fixing a leading state prices a doubled trace from above with an error at most quadratic in the true defect."
use_when: "Half-period kernels are available and averaging easy symmetries might simplify their two-row determinants."
kind: decay-and-gaps
field: "Positive operators and lattice transfer"
status: conditional
checked: "CHECKED by Codex. Derived here. Operator and integral steps by hand. The ordered-ring loss and budget implications were kernel-checked in work/Checks.lean, assuming the displayed scalar inputs."
source: "https://hexagonmath.org/2612.07430v1 §5, positive sector measure and Fejér argument, motivation only. The estimate below is my deduction."
found: 2026-12-28
---

## Statement

**CHECKED by hand, conditional application.** Let \(M\) be Hilbert–Schmidt of norm one and \(A=MM^*\). Choose a contraction \(F\) on the range space with \(F\phi=\phi\) for a unit top eigenvector \(A\phi=p\phi\). Multiplicity is allowed. Put
\[
 W=FM,\quad x=\|W\|_{\rm HS}^2,\quad
 \Delta_F=\tfrac12\sum_{i,j,k,l}|W_{ik}W_{jl}-W_{il}W_{jk}|^2,\quad
 B=1-x^2+\Delta_F.
\]
Use all ordered indices in orthonormal bases, or integrate all four variables for a square-integrable kernel on standard measure spaces. Write \(s=1-\operatorname{Tr}(A^2)\) and \(e=-\log(1-s)\). Then
\[
 s\le B\le s+(1-p)^2\le s+s^2 .
\]
If \(s\le1/4\) then \(B\le e\). If \(B\le199/20000\) then \(199e\le200B\). Thus for a finite family with weights \(w_i\ge1\) and \(Q=\sum_i w_i B_i\),
\[
 Q\le 199/20000\quad\Longrightarrow\quad
 \sum_i w_i e_i\le1/100\quad\Longrightarrow\quad Q\le1/100 .
\]
This is a test at a prescribed tolerance. In the interval between the thresholds one must use more information.

## Why it works

**CHECKED.** Expand the squared minors. The diagonal terms give \(x^2\) and the cross term gives \(-\operatorname{Tr}[(FAF^*)^2]\) after the factor \(1/2\). Cauchy–Schwarz justifies the integrated cross term. Hence \(B=1-\|FAF^*\|_{\rm HS}^2\). Since \(F^*\phi=\phi\) by equality in the contraction bound, the top line splits off on both sides. On its complement write \(v=\|A_\perp\|_{\rm HS}^2,\ w=\|F A_\perp F^*\|_{\rm HS}^2,\ r=1-p\). Then
\[
 0\le w\le v\le r^2,\qquad B-s=v-w,\qquad
 s\ge r,\quad s=2r-r^2-v\ge 2pr .
\]
The penultimate inequality uses \(\operatorname{Tr}A^2\le p\operatorname{Tr}A\). For \(s\le1/4\), \(p\ge3/4\) gives \(3r\le2s\) and \(B\le s+s^2/2\). Integration of \(1/(1-t)\) between zero and \(s\) gives
\[
 s+s^2/2\le e\le s(2-s)/(2(1-s)).
\]
Use \(1+t\) below and the endpoint chord above. For \(20000s\le199\) we have \(201s\le2\), giving \(199e\le200s\). Apply these bounds termwise. All terms are nonnegative.

**CHECKED, link to the paper.** If \(F=\sum_j a_j U_j\) for unitaries fixing \(\phi\) and probability weights, \(x=\sum_{jk}a_ja_k\operatorname{Tr}(A U_j^* U_k)\). Consecutive powers of one symmetry with equal weights yield the Fejér kernel divided by its value at zero. A full finite group average projects to invariant states. There is no need for a growing number of distinct characters in this test.

## Limits

**CHECKED.** Even without a fixed top state one has \(s\le B\) by the ideal norm bound. The reverse estimate fails for rank-one \(A\) and \(F\) projecting off its range. If \(F=I\) the original problem returns. If two equal weights sit on invariant lines, \(x=1\) yet \(\Delta_F=1/2\). A filter that makes the minor term easy can make \(1-x^2\) large. The two terms share the original normalization. Renormalizing \(W\) would erase this cost.

**CHECKED scope.** [Lean source](../work/Checks.lean) and [log](../work/lean.log) cover the ordered-ring implications from scalar trace and log assumptions. Kernel representation, fixed-vector existence and logarithm bounds are hand arguments. No Wilson bound has been supplied.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED, first test.** For an even periodic side \(D\), \(M=T^{D/2}/\sqrt{\operatorname{Tr}T^D}\). Average the spatial center transformations before taking minors. For a positive kernel a top vector can be taken nonnegative and averaged over the finite commuting symmetry group, provided it acts by measure-preserving maps and preserves the operator. With that choice of \(F\), \(x\) is the fraction of trace in the neutral sector. First test \(1-x^2\), then the neutral determinant on commuting holonomies and a neighborhood of them. See the [four-axis budget](../coverage.md#four-axis-test). An argument using only symmetry works also for U(1). The missing estimate must compare the actual nonabelian weights uniformly in the cutoff. No priority claim.
