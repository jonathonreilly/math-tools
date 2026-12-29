---
name: Bounding variation by many descriptions of one gradient
does: Combine sparse directional representations of nearly equal maps into a dimension-saving first-moment bound.
use_when: Each direction has many favorable coordinate systems but the good systems vary with the point and output coordinate.
kind: bound
field: Metric geometry
status: proved
checked: CHECKED by Codex — derived the explicit budget form and checked the smoothing and coarea factors. The random nets were not audited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Near-square-root-logarithmic-integrality-gaps-for-uniform-sparsest-cut-September-24-2026/Near-square-root-logarithmic-integrality-gaps-for-uniform-sparsest-cut-September-24-2026.pdf §5, contraction argument, with the direction lemma in §2
found: 2026-12-26
---

## Statement

**PROVED in the source construction. CHECKED in the following parameterized form.** Let \(T=(-1,1)^m\) with uniform law and \(S,D\ge1\). Let \(H_s\) be \(C^1\) maps near \(\bar T\) into \(\mathbb R^D\). Suppose at each \(x\in T\),
\[
 \nabla H_{s,\alpha}=\sum_i b_{si\alpha}u_{si},\quad
 \sum_{i,\alpha}|b_{si\alpha}|\le B,\quad
 \sum_\alpha\|\nabla H_{s,\alpha}-\nabla H_{1,\alpha}\|_2\le E
\]
for every \(s\), with finitely many directions. For each unit \(v\), at least \(\gamma S\) charts satisfy \(\max_i|\langle v,u_{si}\rangle|\le\eta\), where \(0<\gamma\le1\). Then
\[
 \sum_\alpha\|\nabla H_{1,\alpha}\|_2\le(\eta B+E)/\gamma,\quad
 \mathbb E\|H_1(X)-H_1(Y)\|_1\le(\eta B+E)/\gamma
\]
for independent uniform \(X,Y\). Replacing \(H_1\) by a map within mean \(\ell_1\) distance \(e\) costs \(2e\).

## Why it works

For each nonzero component gradient choose its own unit direction. In a good chart project onto it, paying \(\eta\sum_i|b_{si\alpha}|\) plus the component error. Sum over good charts, enlarge the nonnegative right side to all charts, **then** sum over components. For the second inequality rotate between two independent standard Gaussian vectors through a right angle and apply \(2\Phi-1\) coordinatewise (\(\Phi\) the normal distribution function). Velocity is independent of position. Its projected mean absolute value and the coordinate Lipschitz bound each supply \(\sqrt{2/\pi}\), canceling the path length \(\pi/2\).

**PROVED application.** For cellwise constants on the larger cube with interfaces \(u_{si}\cdot x=k\tau\), within-chart normals nonparallel and \(|u_{si}|\ge1/2\), smooth at product scale \(0<\lambda<1\) with a smooth probability bump \(\rho\) supported in \((-1,1)\) per coordinate. A jump bound \(\tau L_i\) in \(\ell_1\) gives a coefficient budget per normal at most \(L_i(1+2\tau\sqrt m\|\rho'\|_1/\lambda)\). Indeed, convolving the interface measures gives \(\tau L_i\sum_k h(k\tau)\) with \(h\) the projected smoothing density. Its derivative has integral norm at most \(2\sqrt m\|\rho'\|_1/\lambda\) by conditioning on all but the largest coordinate of the normal. Compare each lattice value to the mean over one cell. Uniform chart mismatch \(r\) costs \(E\le mr\|\rho'\|_1/\lambda\).

## Limits

Small projections alone give nothing if the coefficients grow reciprocally. A common change of coordinates must preserve the actual scalar observable. Mean variation does not control worst-case tails.

## Tried on

- **ARGUED — SU(2) full transfer estimate (2026-12-26), failed for rotations alone.** Try different local color frames for the same boundary response. For a unit gradient, any good representation without mismatch needs coefficient sum at least \(1/\eta\) just by projection. A frame rotation supplies no saving without an independent budget for all coordinates. Test that budget before smoothing.
- **ARGUED — Uniform sparsest cut (2026-12-26), worked for the paper's contraction step.** With \(\gamma=1/2,\ \eta=O(\sqrt{\log m/m}),\ B=O(m\log^2m)\), small mismatch leaves \(O(\sqrt m\log^{5/2}m)\). A sharper integrality gap would need lower interface cost or improved directional control.
