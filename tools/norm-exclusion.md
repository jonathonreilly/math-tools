---
name: Excluding all omitted supports by residue degree
does: Construct a nonzero integral class with zero generic restriction using a totally ramified divisor and an incompatible norm valuation.
use_when: A proper curve loses points on localization and every lost residue degree has a common prime factor.
kind: counterexample
field: Algebraic K-theory
status: proved
checked: Codex checked the Eisenstein and Frobenius tests, the Steinberg cancellation and the transfer contradiction by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-Integral-Degree-Three-Gersten-Counterexample-September-26-2026/paper.pdf §§2–5, especially the norm detector and finite-open localization
found: 2026-12-28
---

## Statement

**PROVED.** Let \(\zeta\) be a primitive fifth root, \(L=\mathbb Q_5(\zeta)\), \(V=\mathcal O_L\), \(\pi=1-\zeta\). For
\[
 A=(V[x,y]/((x-1)^5-xy^4+y^5+\zeta))_{(\pi,x,y)}
\]
the paper constructs \(c\in K_3(A)\) vanishing in \(K_3(\operatorname{Frac}A)\) with nonzero image in \(G_3(A[1/\pi];\mathbb Z/5)\). The ring is regular local of dimension two, with \(\pi\in\mathfrak m^2\).

The reusable criterion in §§4–5 is as follows. Fix \(\beta\in K_2(L;\mathbb Z/5)\) with coefficient boundary \([\zeta]\). On an integral projective curve over \(L\) let a closed point with field \(D\) survive in every member of a filtered shrinking family of affine opens with flat affine transitions and Noetherian affine limit. If all deleted closed points have residue-field degree over \(\mathbb F_5\) divisible by five, the point pushforward of \(\beta_D[t]\), \(t\in D^\times\), survives in coherent degree three mod five on the limit whenever \(5\nmid v_L(N_{D/L}t)\).

## Why it works

**PROVED with CITED inputs.** For every finite \(E/L\) the paper identifies \(\theta_E(u)=\beta_E[u]\) with an isomorphism \(E^\times/E^{\times5}\to K_3(E;\mathbb Z/5)\). In the motivic spectral sequence only cohomological degree one and weight two survive on this diagonal. The weight-one part of \(\beta\) is nonzero by restriction to an algebraic closure and the coefficient boundary. Its higher weight part cannot contribute. By the projection formula, proper transfer becomes the norm. Thus the functional \(v_L\theta_L^{-1}\bmod5\) kills *every* omitted point transfer, since \(v_L(Nu)=[k_E:\mathbb F_5]v_E(u)\). If a class vanished in the limit, continuity would make it vanish at a finite stage. Coherent localization would express it on the projective curve by omitted classes. Proper pushforward contradicts the functional.

**CHECKED.** Homogenize the defining equation. Modulo \(\pi\) the chart off \([0:0:1]\) has \(s=X/Y\) satisfying \(s^5-s+1=0\). Frobenius subtracts one, giving exact orbit length five. All points specializing at the named point survive inversion of denominators outside the maximal ideal. The original equation has linear term \(-\pi\) modulo the ambient maximal ideal squared, giving regularity. At \(y=0\) the polynomial in \(t=x\) is Eisenstein with constant \(-\pi\), so \(S=A/yA\) is a DVR, \(D=\operatorname{Frac}S\), and \(N(t)=\pi\). Taking \(\eta=1-t\) gives \(\eta^5=\zeta\). The coefficient boundary of \(\beta_D[t]\) is up to sign \(5\{\eta,1-\eta\}=0\) by Steinberg. Thus lift integrally to \(K_3(D)\), then to \(K_3(S)\) by \(K_2(\mathbb F_5)=0\). Push to \(A\). Support kills generic restriction and flat base change gives the detected class.

## Limits

Total extension degree would kill the desired example as well. The residue degree matters. Being a fifth power does not make \([\zeta]\) trivial in integral \(K_1\). I did not rebuild the cited spectral sequence, norm-residue comparison or continuity theorem. The test alone determines neither the order nor rational survival of the class.

## Tried on

- **Yang–Mills (2026-12-28), no use seen.** Exclusion by a valuation modulo five gives no smallness of positive real weights. Even a single omitted residue degree prime to five removes this detector's guarantee.
