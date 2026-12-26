---
name: Pressure comparison by cutting to a common law
does: Replace a bulk free-energy comparison by a covariance estimate along weakened seams.
use_when: A normalization cancels volume terms and one can interpolate couplings on a separating cut.
kind: comparison
field: Lattice statistical mechanics
status: proved
checked: CHECKED differentiation and the two-seam extension to Wilson measures here. No decay estimate assumed for Wilson.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-mass-bounds-for-the-two-dimensional-O4-model-September-23-2026/paper.pdf §3.12, comparison of bond expectations and partition functions | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-canonical-massive-continuum-limit-of-the-two-dimensional-O3-model-October-4-2026/massive-continuum-o3.pdf §2.5, preliminary estimate
found: 2026-12-22
---

## Statement

**PROVED · Common interior.** In two finite product systems with weights \(\exp(H_i+t B_i)\), \(0\le t\le1\), take bounded real exponents and bounded observables \(A_i\) whose laws agree at \(t=0\). Then
\[
 E_{1,1}A_1-E_{2,1}A_2
 =\int_0^1[\operatorname{Cov}_{1,t}(A_1,B_1)-\operatorname{Cov}_{2,t}(A_2,B_2)]\,dt .
\]
Use the sum of interactions crossing a box as \(B_i\). At zero the central bond sees precisely the same free box on both tori. For isotropic nearest-neighbor \(S^3\) ferromagnets with interaction \(b\,q_x\cdot q_y\), an even square side \(n\ge4\) and one horizontal mean \(e_b(n)\),
\[
 4\log Z_\beta(n)-\log Z_\beta(2n)
 =8n^2\int_0^\beta(e_b(n)-e_b(2n))\,db .
\]
This is useful with polynomial losses if the reference box can grow enough before [freezing it](freeze-box.md).

## Why it works

**CHECKED · Two seams, a refinement for the library.** Write \(F_0,F_1\) for log integrals of two common-base systems with exponents \(H_i+s A_i+t B_i\), \(s,t\in[0,1]\), bounded real data, positive finite base measures. Require \(F_0=F_1\) on both coordinate axes, e.g. by relabeling variables independently on two shores. Then
\[
 F_0(1,1)-F_1(1,1)
 =\int_{[0,1]^2}\big(\operatorname{Cov}_{0,s,t}(A_0,B_0)
                  -\operatorname{Cov}_{1,s,t}(A_1,B_1)\big)\,ds\,dt .
\]
The mixed derivative of a log integral is the connected covariance. The three other corners cancel by the two cut identities. This bypasses interpolation of the bulk coupling from zero.

## Limits

One must compare the actual integrals with identical measure conventions. On a constrained ensemble deleting interactions might leave shared degrees of freedom. Mixing only at the uncut coupling does not control the interpolation. Summing pair bounds absolutely across two faces can still cost a power of the cutoff.

## Tried on

- **CHECKED · Yang–Mills (2026-12-22), identity worked, estimate open.** The [Wilson calculation](../work/openai/b03/wilson.md) uses two copies, joined straight or exchanged at one face. Removing either of two opposite seams makes the choices isomorphic. Keep the *signed difference* before estimating. Reject an absolute estimate that still pays the areas of both faces at fixed physical separation. The identity also holds for U(1).
