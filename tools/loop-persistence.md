---
name: A winding character that survives local cycle moves
does: Bound the decorrelation possible in one stationary update from its exposed plaquettes, even on center-invariant observables.
use_when: An averaging argument needs a fixed contraction from moving a few links of a long ordered product.
kind: counterexample
field: Compact groups and lattice gauge theory
status: conditional
checked: CHECKED by Codex by hand. Lean verifies variance, radial and energy arithmetic given the indicated identities. The transfer, Haar and geometric steps are hand arguments.
source: Tree comparison, abelian inspiration only. Separate derivation below using the temporal gauge construction in library entry line-holonomy, part 3 https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/the-additive-indecomposability-of-the-primes-September-24-2026/build/sections/06-tree.tex#L127-L176
found: 2026-12-26
---

## Statement

CHECKED extension of the [ordered cycle test](ordered-cycle.md). This estimate is derived here. The cited paper treats a different probability law.

On a periodic \(D^4\) lattice, \(D\ge3\), give the \(SU(2)\) links Wilson law with Haar reference probability, action \(\beta\sum_p u(U_p)\), \(u(g)=1-\tfrac12\operatorname{tr}g\), \(\beta\ge1\). Write \(e=E u(U_p)\) for one plaquette. Fix a straight line winding once, with holonomy \(H\). Let \((X,Y)\) be **any coupling with both marginals equal to this law**. Suppose the only potentially changed links of that line are a fixed list of at most \(k\) links. For each listed link there must be a fixed incident plaquette on which the other three links are unchanged almost surely. These hypotheses may be imposed separately in each component of a mixture of such stationary couplings with the same line and bound \(k\).

Let \(\chi_d\) be the dimension-\(d\) irreducible character, \(F=\chi_2(H)\), \(G=\chi_3(H)=F^2-1\). Set \(\mathcal E(f)=E[(f(X)-f(Y))^2]/2\). Then
\[
 \operatorname{Var}F\ge1,\qquad \mathcal E(F)\le16 k^2 e .
\]
If \(3(6\beta/(4+6\beta))^D\le1\), then also
\[
 \operatorname{Var}G\ge1,\qquad \mathcal E(G)\le64 k^2 e .
\]
Both observables are gauge invariant and \(G\) is invariant under a center flip. The corresponding correlations are at least \(1-16 k^2 e\) and \(1-64 k^2 e\). For a reversible update each quotient bounds the Poincaré gap from above on a sector containing the test and preserved by the update.

## Why it works

**A lower bound with no volume prefactor.** Multiplying all temporal links through one seam by \(-I\) gives \(E F=0\). For all \(d\), \(E\chi_d(H)\ge0\). To see this, use the line direction as time. Gauge away temporal links successively from slice zero, leaving the tuple \(g\) of line products on the seam. At fixed temporal links these are translations of the spatial Haar variables. Each final temporal link can be replaced by its line product with Haar Jacobian one. Let \(w\) be spatial plaquette weight. The untwisted transfer has kernel
\[
 T(A,B)=\sqrt{w(A)w(B)}\prod_{b\ {\rm spatial}} e^{-\beta u(A_b B_b^{-1})}.
\]
It is positive by expanding exponentials of unit-quaternion dot products into tensor powers, and Hilbert–Schmidt by compactness. With \(R(g)\) the action by spatial gauge transformations, the seam weight is \(\operatorname{Tr}(T^D R(g))\) up to inversion of \(g\). This follows by composing kernels around the periodic direction and pairing two Hilbert–Schmidt factors. At the site \(v\) of the line,
\[
 \int \chi_d(g_v)\operatorname{Tr}(T^D R(g))\,dg
 =\operatorname{Tr}\left[(T^D\otimes I_d)
 \int R(g)\otimes\rho_d(g_v)\,dg\right]\ge0 .
\]
Here \(\rho_d\) is unitary, the integral is an orthogonal projection by Haar invariance and the character is real. Divide by the positive partition function. The elementary \(SU(2)\) character identities \(F^2=1+G,\ G^2=1+G+\chi_5(H)\) now give the variance bounds provided \(0\le E G\le1\).

**One Fourier coefficient suffices.** Condition on all links off this line. No plaquette uses two line links. Each conditional factor is a translate of density proportional to \(e^{\kappa\cos\theta}\) with eigenangle \(\theta\) and \(0\le\kappa\le6\beta\), since each of six staples contributes a dot product with a unit quaternion. For the centered tilt its mean adjoint matrix is \(aI\) by conjugation invariance, \(3a=3-4s\), \(s=E\sin^2\theta\). The radial Haar factor is proportional to \(\sin^2\theta\). Integrate the derivative of \(\sin^3\theta\cos\theta\,e^{\kappa\cos\theta}\) from 0 to \(\pi\). This gives \(3=4s+\kappa E(\sin^2\theta\cos\theta)\le(4+6\beta)s\). Also \(a\ge-1/3\). Hence \(|a|\le6\beta/(4+6\beta)\). Translations preserve the norm. Multiply the independent means and take the trace to obtain the stated test for \(E G\).

**Price the change.** Put \(d(A,B)=\|A-B\|_{\rm op}\), the Euclidean distance on unit quaternions. The change of each listed link equals its plaquette change in this distance, including inverse orientations. By the triangle inequality via identity its mean square is at most \(8e\), since \(d(U,I)^2=2u(U)\). Telescoping the product and using Cauchy gives \(E d(H_X,H_Y)^2\le8k^2e\). The Lipschitz constants are 2 for \(F\) and 4 for \(G\). Indeed, for unit vectors \(x,y\) the sum and difference are orthogonal, so \(|x_0^2-y_0^2|\le\|x+y\|\|x-y\|/2\le\|x-y\|\). This proves both costs. Stationarity identifies \(\mathcal E\) with variance minus covariance.

## Limits

The [plaquette bound](../coverage/openai.md) makes the cost vanish for fixed \(k\) as \(\beta\to\infty\). The even test needs the displayed length condition, for instance \(D/\beta\to\infty\). A state-dependent choice among many witnesses can bias the plaquette energy. A mixture argument requires stationary components. A coordinated sheet with no exposed witness, or a long sequence of steps, can evade this estimate. Persistence for a sampler does not imply persistence under physical Euclidean time evolution.

## Tried on

- Yang–Mills (2026-12-26, CHECKED, failed as a uniform contraction). Even exact conditional resampling on a fixed small cycle has a slow gauge-invariant test if it satisfies the exposure condition. Test any proposed comparison for access to the adjoint winding observable. A contraction restricted to a space orthogonal to this mode needs its own test.
- Critical slowing down of local gauge samplers (2026-12-26, ARGUED, open). Try a weighted sum of line tests for a whole sweep. Sequential updates can change the same witness plaquette many times, so the one-step estimate alone does not determine a dynamic critical exponent.
