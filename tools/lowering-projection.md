---
name: Detecting a limiting projection at one growth level
does: Pulls a limiting image back to one stage and identifies the exact obstruction to injectivity there.
use_when: A repeated operator improves allowable growth but becomes idempotent only after taking a union.
kind: local-to-global
field: Functional analysis and cohomology
status: proved
checked: CHECKED by hand here for directed modules without injective transitions. The analytic estimates on propagators are not verified.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-II-Comparison-to-Galois-cohomology-December-25-2026/build/main.tex#L39766-L39813 (§66, projection detection following comparison of growth levels)
found: 2026-12-27
---

## Statement

**PROVED on germ cohomology. CHECKED module form.** Let \(V_s\) be modules indexed by \(s>0\), with compatible maps \(i_{s,t}\) for \(s\le t\). Suppose \(0<\rho<1\) and maps \(D_s:V_s\to V_{\rho s}\) commute with transitions. Put \(P_s=i_{\rho s,s}D_s\). Assume the induced \(P\) on the direct limit is idempotent. Then
\[
 \operatorname{im}P_s\longrightarrow\operatorname{im}P
\]
is onto for every \(s\), with kernel precisely the elements of \(\operatorname{im}P_s\) killed by some power of \(P_s\). It is an isomorphism if \(P_s\) itself is idempotent.

## Why it works

**CHECKED.** Represent a preimage of the desired element at \(t\ge s\). Choose \(n\) so \(\rho^n t\le s\). Apply \(n\) lowering maps, include into level \(s\) and apply \(P_s\) once. In the limit this is \(P^{n+1}=P\). Conversely a class dying at \(t\) is killed by lowering back to \(s\). Naturality identifies the composite with \(P_s^n\). A nilpotent class in the image dies because \(P\) acts as the identity there.

**PROVED.** II compares growth bounds \(t_i d^\beta\) at depths \(d\), \(0<\beta<1\). For each block of delay \(a\) from \(j\) to \(k\), strict inequalities \(t_k>e^{-\beta a}t_j\) in the relevant degrees permit a common reduction of target scales on finitely many blocks. In the sheaf setting lifting and killing are local. The algebra above requires no companion. The estimates for §66 feed the strong BSD disk comparison.

## Limits

If \(\rho=1\), identity operators on an increasing chain with a proper union already refute surjectivity. Surjectivity has no bound on the cost of the lift. Without finite-level idempotence the kernel can be nonzero.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), open only as a domain test.** A smoothing projector preserving a low-energy subspace could reduce detection to one regularity class. First test whether it improves a weight by a factor strictly below one independent of the mesh. Even a yes would give no contraction in physical time. Smoothing of a free massless field makes that distinction essential.
