---
name: Spreading on disjoint translates with exact supported transport
does: Spreads a localized symbol over many translates while preserving multiplication on its support and its projection trace.
use_when: A shear acts on a narrow spectral rectangle and an operator needs diffuse coefficients without loss of its class.
kind: algebraic
field: Group operator algebras
status: proved
checked: CHECKED by Codex for the Diophantine margin, the supported products and the two-by-two projection path. Global simultaneous voltage construction not checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Torsion-Free-Counterexample-to-Reduced-Baum-Connes-Injectivity-September-23-2026/paper.pdf §5, supported spreading and §8, supported Bott transport
found: 2026-12-28
---

## Statement

PROVED. In the regular algebra of the integer Heisenberg group with \([x,y]=z\) central, take torus coordinates \((\theta,\xi)\) for \(z,x\) modulo one. Let \(E_i\) be the Borel projection of \(\|\theta-\alpha\|\le R/Z_i,\ \|\xi\|\le R/N_i\), where \(\alpha=(\sqrt5-1)/2\), \(J_i\) a positive integer, \(R,N_i,Z_i>0\), and
\[
 1/(6J_i)-2RJ_i/Z_i>2R/N_i.
\]
For \(T_i=\sum_{|j|\le J_i}a_{ij}\lambda(y)^j,\ \sum_j|a_{ij}|^2=1\),
\[
 E_i T_i^*T_i E_i=E_i,\qquad \tau(T_iE_iT_i^*)=\tau(E_i)\le4R^2/(Z_iN_i).
\]
The image is a projection. For matrix symbols \(f=E_i f E_k,\ g=E_k g E_l\), the maps \(f\mapsto T_i f T_k^*\) are contractive, respect adjoints and compose to \(T_i fg T_l^*\).

A related exact transport rule holds in any \(C^*\)-algebra \(B\). If \(e\) is a scalar matrix projection, \(a=a^*\in M_m(B)\), \(e+a\) is a projection in the unitization and \(v\in B\) acts identically on matrix indices with \(v^*va=a\), then \([e+a]-[e]=[e+vav^*]-[e]\) in \(K_0(B)\).

## Why it works

CHECKED. The quadratic conjugate of \(\alpha\) gives \(\|n\alpha\|\ge1/(3|n|)\) by taking the nonzero integer norm of \(n\alpha\) minus its nearest integer. Shearing \(\xi\) by \(-j\theta\) separates all translates by the displayed margin. Orthogonality kills every cross term in \(E_iT_i^*T_iE_i\). The trace counts one rectangle by cyclicity, independently of the number of terms.

For transport take \(W=(\cos t\,I,\sin t\,v)^T\) as a block column. Then \(aW^*Wa=a^2\), and \(ea+ae+a^2=a\). Hence \(\operatorname{diag}(e,e)+WaW^*\) is a projection path between the stabilized endpoints for \(0\le t\le\pi/2\). In the manuscript adjacent layers rotate in disjoint pairs twice, first even to odd, then odd to positive even. Subtracting the two equalities cancels the root by finite additivity.

## Limits

A Borel support projection need not belong to the continuous algebra. The path requires a bounded \(v\) in the specified algebra satisfying the support identity. Spreading only proves a compressed identity. One must verify the stronger identity when applying transport, for example by using an additional cutoff. Uniform boundedness matters in sequence quotients.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct gap application. Disjoint magnetic translates preserve total trace, so counting translates as a gain in pressure fails even in this exact model.
