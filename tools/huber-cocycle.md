---
name: Huber cutoff for stationary cocycles
does: Eliminates zero-slope differences of stationary averaging solutions without assuming integrable absolute heights or independence of future updates.
use_when: Only relative values and volume sublinearity are available, and local updates dissipate a convex functional.
kind: rigidity
field: Stochastic homogenization
status: proved
checked: CHECKED by Codex by localization, truncation of the stationary difference and the order of the two limits. Bulk extraction and contact probabilities were not independently proved.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Uniform-real-Lipschitz-surfaces-on-the-triangular-lattice-October-6-2026/paper.pdf §5, controlled tangent solutions, contact recurrence, zero-slope uniqueness and flux
found: 2026-12-22
---

## Statement

**PROVED.** On the triangular lattice consider a jointly translation- and time-stationary two-sided environment and real relative heights \(w_x(k)\) modulo spatial constants at each integer time. Spatial increments form a cocycle (translation acts by reanchoring). On each step partition into finite connected clusters and update \(w'=Jw\) modulo constants, by finite products of pairwise arithmetic averaging projections within each cluster. Write \(C_x\) for a site's cluster, \(H_x=|C_x|\), and
\(d_x=H_x^{-1}\sum_{y\in C_x}(w_y^2-(Jw)_y^2)\).
Assume finite cluster moments of all fixed orders, \(E d_0<\infty\), and \(E[H_0^a|(Jw-w)_0|]<\infty\) for each fixed \(a\ge0\), using the unshifted output in the displacement. Suppose the union of future contact edges is connected almost surely. Require for each \(\delta>0\) that the fraction of sites of \(B_R\) with \(|w_x-c_R|>\delta R\) tends to zero in probability for suitable spatial constants \(c_R\). Then \(w\) is spatially constant almost surely. Two such solutions over the same environment with a common affine slope (the growth condition after subtracting the same linear function) have identical relative heights under a stationary joining.

## Why it works

**PROVED, CHECKED.** Choose a nonnegative compactly supported Lipschitz cutoff \(a\) equal to 1 on the unit ball. With \(M=\epsilon R\) minimize over \(c\)
\[
 F_R(w)=\min_c\sum_x a(x/R)\Phi_M(w_x-c),\qquad
 \Phi_M(s)=s^2-\bigl(|s|-M\bigr)_+^2 .
\]
The difference \(F_R(Jw)-F_R(w)\) is integrable by the \(2M\) Lipschitz bound, even if each term lacks a mean. Truncate both minima at the same level and pass to the limit to get expectation zero.

Evaluate the new minimum at the old center. Use the minimum cutoff on each cluster for Jensen loss. The residual weights oscillate by \(O(H_x/R)\), so the displacement error after expectation is \(O(\epsilon R^2)\) by stationarity and the weighted moments. Clusters meeting the support from outside can be charged to sites inside using a further cluster-size factor. For fixed \(\epsilon\), sublinearity puts the minimizer within \(o(R)\) of a common center in probability. Indeed an exceptional fraction \(\delta\) contributes at most \(2M\delta\) per unit weight to the slope of the objective. Truncate cluster sizes and losses first. Almost every interior cluster by volume then lies in the quadratic region, on which the loss is independent of the center. Remove truncations by integrability to obtain \(E d_0\lesssim\epsilon\). Now let \(\epsilon\downarrow0\). Every projection preserves the input, so future contacts equate all sites. Apply this to the difference in the joining over the environment for uniqueness.

## Limits

Recurrence is an environment property. Conditioning on a solution depending on future noise can invalidate the contact probabilities. A sufficient test is a sequence of past-measurable good events of probability tending to one, each with finitely many candidate connecting paths and a positive conditional chance for each assigned edge on each visit. Recurrence and cycling the attempts suffice. This gives qualitative uniqueness without a relaxation rate.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED.** No direct gap estimate. Test whether zero local loss forces agreement on all gauge-invariant observables, including global sectors. Connectivity of update supports alone does not show this, and even uniqueness leaves arbitrarily slow modes possible.
