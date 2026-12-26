---
name: Replica exchange with a bounded distortion cost
does: Lower-bound swapped endpoint affinity by a partial involution even when the full probability density changes.
use_when: You can exchange two outputs on most inputs and control the action and Jacobian of the pair jointly.
kind: comparison
field: Probability and smooth dynamics
status: claimed
checked: Author of this entry derived the extension by hand and checked its finite projection and budget inequalities in Lean. The Wilson application is a hand argument.
source: §4 inspiration from the paired Jacobian https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-finite-entropy-system-without-a-smooth-positive-volume-model-September-25-2026/build/sections/04-switching.tex#L445-L679 | §4 source theorem https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-finite-entropy-system-without-a-smooth-positive-volume-model-September-25-2026/build/sections/04-switching.tex#L19-L51 | Prior exact case, Pei, Lemma 3 and proof of (1), pp. 2–3 https://hexagonmath.org/pdf/2612.05729v1#page=2 | Local derivation ../work/wilson.md §§2–4
found: 2026-12-22
---

## Statement

**CITED.** The library's original replica-switch entry uses an exact exchange on an invariant event, motivated by Pei's [Lemma 3 and proof of (1), pp. 2–3](https://hexagonmath.org/pdf/2612.05729v1#page=2). Family 152 [controls the Jacobian of paired joins](complementary-switch.md). The following distortion estimate is an extension derived here.

**CHECKED.** Let \(\mu\) be a probability on a standard Borel space, \(E\) a measurable endpoint map into a standard Borel space, \(s\) a measurable involution there. Put \(p=E_*\mu,\ q=s_*p\), \(A(p,q)=\int\sqrt{dp\,dq}\) against any common reference measure. On a measurable domain \(G\) suppose \(\Phi:G\to G\) is a measurable involution modulo null sets, \(E\Phi=sE\), and \(\Phi_*(\mu|_G)\) and \(\mu|_G\) are mutually absolutely continuous. Let \(r\) be the derivative of the first with respect to the second. Then
\[
 1-A(p,q)\le \mu(G^c)+\int_G[1-\operatorname{sech}((\log r)/2)]\,d\mu
 \le\mu(G^c)+\int_G\min\{1,(\log r)^2/8\}\,d\mu.
\]
For density proportional to \(e^{-S}\) and absolute reference Jacobian \(J\), \(\log r=\log J+S-S\circ\Phi\). If \(r=1\) and independent output laws \(p_x,p_{x'}\) are exchanged, this recovers \(1-A(p_x,p_{x'})^2\le\mu(G^c)\).

## Why it works

**CHECKED.** The restricted measures project to submeasures of \(p,q\). Cauchy–Schwarz in each fibre and monotonicity under increasing either submeasure give \(A(p,q)\ge\int_G\sqrt r\,d\mu\). The involution implies \(r\circ\Phi=1/r\). Thus every even function of \(\log r\) has the same integral under both restricted measures. Integrate \(\operatorname{sech}((\log r)/2)=2\sqrt r/(1+r)\) against their average. This gives the first inequality. For \(u\ge0\), the derivative of \(1-\operatorname{sech}u\) is at most \(u\), and the function is even and bounded by one.

## Limits

**ARGUED.** The two output laws must be compared before renormalizing the good event. Smallness of a Jacobian alone gives no control of the action. Loss on unobserved coordinates can make this estimate arbitrarily weak. Conditional transport attains sharpness with enough freedom, at the cost of knowing normalized conditional laws. The source proves its own smooth switching theorem. This generalization has no independent review. [Finite Lean checks](../work/Switch.lean) cover the finite projection, budget, sign test and tensor product inequalities. They do not verify the Wilson integrals.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — Failed for the literal swap and for fixed link-exchange patterns after a common spanning-tree gauge choice. Even moving each link's exchange boundary separately costs exponentially in spatial volume for \(\beta\ge400\). Open for smoother paired changes of variables. Test one adjacent pair of links for the lost conditional interaction before trying to sum Jacobians. See the [Wilson derivation](../work/wilson.md).
