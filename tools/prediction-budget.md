---
name: Simultaneous likelihood smoothing by prediction
does: One quiet window for all exterior likelihoods and a strict exponent inequality force a small observation residual.
use_when: An order-positive signal must cross many nested cuts, each predictable from the preceding layer.
kind: multiscale
field: Planar critical phenomena
status: proved
checked: CHECKED by Codex — projection argument and sharp exponent threshold. The existence of the required transmission and observation estimates in the lattice model was not independently verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/SLE3-universality-for-weak-finite-range-Ising-interactions-September-23-2026/build/sections/03-transfer.tex#L100-L289 §3, likelihood window and smoothing | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Buffered-comparison-and-stopping-band-resolution-in-critical-Ising-September-23-2026/build/sections/transmission.tex#L645-L687 §4, signed transmission
found: 2026-12-22
---

## Statement

**PROVED, abstracted from the proof.** On a finite probability space take conditional projections \(P_0,\dots,P_m\) onto increasing subspaces, \(m\ge1\), and exterior tests \(h\) of \(L^2\) norm at most \(K>0\) in an exterior subspace. Suppose \(P_m\) restricted to it has Hilbert–Schmidt norm \(\le A\). Some consecutive endpoints \(B,C\) satisfy \(\|(P_C-P_F)h\|\le KA/\sqrt m\) simultaneously for all these tests and every intermediate conditional projection \(P_F\). All norms here are \(L^2\).

Fix \(b>0\), make this error \(\le b^2/(4K)\), and put \(a=P_Ch,\ z=(I-T)a\) for a positive self-adjoint contraction \(T\) on the core space. On the ambient space take \(z\) in the range of \(P_C\) (the core). Subdivide that window by \(Q_0=P_B\le\cdots\le Q_n=P_C\), \(n\ge1\), in projection order. Index the following tests by \(0\le i<n\). Suppose whenever \(\langle Q_i z,h\rangle\ge b^2/2\), a probe \(m_i\) in the range of \(Q_{i+1}\) satisfies
\[
 \langle Q_i z,m_i\rangle\ge c n^{-\alpha},\quad
 |\langle z,m_i\rangle|\le(c/2)n^{-\alpha},\quad
 \|(I-Q_i)m_i\|\le C_0 n^{-\rho}
\]
with \(c,C_0>0\) uniform over windows and subdivisions under consideration. Then \(\|z\|<b\) if \((c/2C_0)^2 n^{1+2\rho-2\alpha}>K^2\).

## Why it works

**CHECKED.** Sum the squared Hilbert–Schmidt norms of the projected increments over an orthonormal exterior basis. Orthogonality bounds the sum by \(A^2\), giving one interval before choosing \(h\). If \(\|z\|\ge b\), then \(\langle z,a\rangle\ge\|z\|^2\) and the window bound triggers every probe. Pair \((Q_{i+1}-Q_i)z\) with \((I-Q_i)m_i\). Each increment costs squared norm at least \((c/2C_0)^2n^{2\rho-2\alpha}\), contradicting their common budget.

**PROVED / CITED.** In §3 the exterior joint-to-product density controls \(A\). Observing spins with independent Gaussian noise preserves ferromagnetism after conditioning. Conditional FKG makes the residual pair nonnegatively with increasing tests. Signed transmission gives \(\alpha=7/8-\eta\), prediction gives \(\rho=3/8\). Smearing first and increasing signal strength next suppresses \(\langle z,m_i\rangle\) for fixed \(n\), before refining the mesh.

## Limits

**CHECKED.** At \(\alpha=\rho+1/2\) there is no accumulating power. One good interval can depend on mesh. Smallness for bounded tests gives no lower bound on the weight of an excitation.

## Tried on

- **ARGUED · SU(2) (2026-12-22), open.** For proposed gauge-invariant collar probes, compare the innovation exponent with the lower bound for transmission on a common vacuum-orthogonal family. Kill this proof if the conditional kernel has divergent Hilbert–Schmidt norm without a usable restriction, or \(\alpha-\rho\ge1/2\) without a compensating gain. No analogue of signed transmission was obtained.
- **ARGUED · [Critical three-dimensional Ising scaling limit](https://arxiv.org/abs/1707.00520) (2026-12-22), untested.** For conformal scaling on the cubic lattice, try common smoothing on nested two-dimensional shells. Measure transmission and innovation for the same smeared magnetization. An exponent difference of at least \(1/2\) without another gain would rule out the power argument. Smoothing alone would not prove conformal covariance.
