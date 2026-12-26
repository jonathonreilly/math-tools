---
name: Relative cost of prescribed fresh splits
does: Delay branching depths to bound absolute extension errors even after dividing by a small signed coefficient.
use_when: A hierarchical observable is isolated by a rare prescribed branching event.
kind: bound
field: Diluted spin glasses
status: proved
checked: CHECKED by Codex — checked the uniform count including repeated depths and the three-copy variance reduction. Did not check the full perturbation selection and induction.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Mezard-Parisi-formula-for-diluted-spin-glasses-September-23-2026/build/sections/trees.tex#L337-L458 §3, reference totals and charging | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Mezard-Parisi-formula-for-diluted-spin-glasses-September-23-2026/build/sections/decorrelation.tex#L234-L295 §7, shifted copies | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Mezard-Parisi-formula-for-diluted-spin-glasses-September-23-2026/build/sections/decorrelation.tex#L526-L566 §7, marker anchor
found: 2026-12-22
---

## Statement

**PROVED.** Use a tree of \(q\ge1\) old leaves at depth \(L\ge1\) with one designated anchor, retaining every unary vertex. Put \(m_d=d/L,\ \delta=1/L\). Assign \(k\) successive colors either to unused nonanchor old leaves (weight 1), or to a new path diverging at a current internal vertex at depth \(d\) with \(n\) children (weight \(m_d-nm_{d+1}\)). New paths end at \(L\). Let \(c_E\) multiply the weights. Prescribe the full anchored colored shape with depths. Without extra restrictions the signed sum equals
\[
 \prod_{v\ \mathrm{branching}}\prod_{j=1}^{a_v-1}(m_{d_v}-jm_{d_v+1})
\]
where \(a_v\) counts children in the prescribed shape. If \(b\le k\) specified branching vertices have depths absent from the branching depths of the old tree, even after additional restrictions
\[
 \sum_E|c_E|\le {k!\over(k-b)!}(q+k)^b[2(q+k)]^{k-b}\delta^b .
\]
When each specified \(m_{d_v}\ge\eta>0\), division by the absolute product for those vertices costs at most the same prefactor with \(\delta^b\) replaced by \(\eta^{-\sum_v(a_v-2)}\).

## Why it works

**CHECKED.** At a divergence with \(j\) children already used by reference paths, each unreferenced subtree contributes \(m_{d+1}\) by cancellation of interior weights against its leaves. Adding the direct fresh choice gives \(m_d-jm_{d+1}\). For the absolute bound charge each required vertex to the step when it first splits. It was unary, so that step costs only \(\delta\) per choice, with at most \(q+k\) choices at a fixed depth. One step cannot create two splits. Unrestricted steps cost at most \(2(q+k)\). This reasoning allows different vertices at equal depths.

**PROVED.** Shift separated interior branching depths by one before asking for copies. After relative error control and projection of proper children onto conditional means, the signed identity yields a three-copy test. For conditionally iid vectors \(X,Y,Z\in[-1,1]^N\) with conditional covariance \(C\) and mean \(\mu\), the conditional mean square of \(X^T(Y-Z)/N\) is \(2(\operatorname{tr}C^2+\mu^TC\mu)/N^2\). A marker branching one level before the old first split separately tests the remaining conditional mean.

## Limits

**CHECKED.** First take the system-size limit at fixed depth. Near the root the extra lower bound by \(\eta\) fails. A shift that collides with an old branching depth can lose its factor. The paper uses depth averages, without uniform concentration on every prescribed tree.

## Tried on

- **ARGUED · SU(2) (2026-12-22), no direct use.** A replica argument would need a genuine hierarchical signed identity. Simply delaying a geometric blocking step on a torus does not make its cost \(1/L\).
