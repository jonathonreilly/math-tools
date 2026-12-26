---
name: Adjoint descent preserving a multiplier ideal inclusion
does: An integral along the fibres constructs a positive base presentation while retaining a scheme on which contractions can descend.
use_when: The adjoint is pulled back as a real cohomology class and taking the reduced bad locus would lose the induction hypothesis.
kind: local-to-global
field: Compact Kähler birational geometry
status: proved
checked: CHECKED by Codex for the lower chart exponent, sign of regularization, rounding and direction of scheme inclusion.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Log-abundance-for-compact-Kahler-spaces-under-logarithmic-Iitaka-subadditivity-October-6-2026/build/sections/03c-base-presentations.tex#L11-L170 (Preparation and base presentations) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Log-abundance-for-compact-Kahler-spaces-under-logarithmic-Iitaka-subadditivity-October-6-2026/build/sections/03c-base-presentations.tex#L171-L432 (Fibre metric and multiplier ideal) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Log-abundance-for-compact-Kahler-spaces-under-logarithmic-Iitaka-subadditivity-October-6-2026/build/sections/03c-base-presentations.tex#L433-L644 (Contraction descent on closed subspaces)
found: 2026-12-26
---

## Statement

**PROVED, in the prepared form.** Let \(f:X\to Z\) be a projective contraction of normal irreducible compact Kähler spaces (surjective with \(f_*\mathcal O_X=\mathcal O_Z\)). Take projective resolutions \(p:U\to X,\ \mu:W\to Z\) by smooth compact Kähler manifolds, with reduced exceptional divisor \(F\) of \(\mu\) simple normal crossings (SNC) and \(fp=\mu q\) for a projective contraction \(q:U\to W\). Assume
\[
 q^*\mu^*\gamma=[K_U+C]+\beta,\qquad
 J=p_*\mathcal O_U(-\lfloor C\rfloor)
\]
for a real Bott–Chern \((1,1)\)-class \(\gamma\) on \(Z\), a Kähler class \(\beta\) and a real SNC divisor \(C\) with negative coefficients only over \(p\)-exceptional primes. Let \(N=V(J)\), \(I=f_*J\). Then \(R^if_*J=0\) for \(i>0\) and \(f_*\mathcal O_N=\mathcal O_Z/I\). If \(N\) dominates \(Z\), \(I=0\). Otherwise there is a projective resolution \(\tau:T\to Z\) through \(W\), a Kähler class \(\beta_T\) and SNC real divisor \(C_T\) negative only on exceptional primes, with
\[
 \tau^*\gamma=[K_T+C_T]+\beta_T,\qquad
 I\subseteq J_Z=\tau_*\mathcal O_T(-\lfloor C_T\rfloor).
\]
Consequently \(V(J_Z)\subseteq V(I)\) with the full ideal structures.

## Why it works

**CITED.** Relative vanishing for the fractional pair \((U,\{C\})\) over both \(X,Z\), followed by Leray, gives the direct images. **PROVED.** In the nondominating case horizontal coefficients are below one. The line \(L=-K_{U/W}-\lfloor C\rfloor\) has a metric of curvature \(\beta+[\{C\}]-q^*\rho\), with \(\rho\) representing \(\mu^*\gamma-c_1(K_W)\). The canonical meromorphic section of \(-\lfloor C\rfloor\) generates the rank-one relative direct image over good points. Write \(e^{-\psi}\) for its squared fibre norm integrated there. **CITED** sharp disk extension, applied after removing a horizontal base potential, gives the submean inequality for the negative log by Jensen. Thus \(\rho+dd^c\psi\ge a\omega_W\) there for some \(a>0\).

**PROVED.** At \(t=z^u\) over a missing prime, with boundary coefficient \(c\), the integral is at least a constant times \(|t|^{-2(c+u-1)/u}\) by the base Jacobian. Choose a nonexceptional component when available. Add \(m\log|s_F|^2\) to \(\psi\) to extend over exceptional primes. Regularize the resulting weight \(\varphi\) with analytic singularities, retaining half the positivity and \(\varphi'\ge\varphi-O(1)\). On a resolution \(r:T\to W\) write the resulting current as \([H]+\zeta\). Put \(\tau=\mu r\),
\[
 C_T=H-mr^*F-K_{T/W}+\eta G,\qquad
 \beta_T=[\zeta]-\eta[G]
\]
with \(G\ge0\) exceptional, \(-G\) relatively ample, \(\eta>0\) sufficiently small (omit if unnecessary). This gives the exact class and a Kähler part.

**CHECKED.** For \(v\in I\), Fubini gives integrability of \(|\mu^*v|^2e^{-\psi}\) from the upstairs floor condition. Replacing \(\psi\) by \(\varphi'-m\log|s_F|^2\) increases the density by at most a bounded factor. At a prime let \(j,h,d,k\) be the orders of \(\tau^*v,H,r^*F,K_{T/W}\). Integrability gives \(j-h+md+k>-1\), hence \(j\ge\lfloor h-md-k\rfloor\). Choose \(\eta\) so no floor changes.

## Limits

**PROVED.** An initial preparation interpolates two presentations of the same adjoint with small positive weight on the Kähler one. Floors can decrease at integral coefficients. This gives \(J_{\rm old}\subseteq J\), enough to restrict an existing contraction. The equality for \(f_*\mathcal O_N\) lets one descend the map on \(N\) to \(V(I)\) using coordinate functions, including nilpotents, then restrict to \(V(J_Z)\). This uses projective fibres covered by chains of curves and a map contracting the zero-degree curves of the pulled-back class. **CHECKED.** Equality of the base ideals is not needed. I did not verify the global modified-big preparation, sharp extension or regularization theorems independently.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. Fibre integration there would require a uniform replacement for the curvature and sharp extension inequalities.
- **ARGUED · Kähler abundance (2026-12-26).** Useful precisely where an induction hypothesis is available on the original multiplier subscheme. A reversed ideal inclusion would leave a larger base subscheme untreated.
