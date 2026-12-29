---
name: A collision bound in the antisymmetric part of a product state
does: Bound the fraction of antisymmetric trace in equal measurement outcomes by the largest single-copy probability.
use_when: A subtraction of swapped traces is small and an absolute error on two independent copies would lose that scale.
kind: comparison
field: Quantum probability and lattice gauge theory
status: claimed
checked: CHECKED by Codex by hand via conditional density matrices, the one-link Haar test and convexity.
source: https://hexagonmath.org/2612.09568v1 pp. 4–5, Lemma 2 for posterior losses, and https://hexagonmath.org/2612.09572v1 pp. 4–5 for projection comparisons. Both are motivations only. The trace bound and Wilson application are derived here.
found: 2026-12-28
---

## Statement

**CHECKED by hand · New application.** On a separable complex Hilbert space let \(\rho\) be positive trace class with trace one. Put \(B=\operatorname{Tr}\rho^2\), \(S\) the two-copy swap and \(W=(I-S)(\rho\otimes\rho)\). Let \(A_i\ge0\) be countably many bounded effects with \(\sum_i A_i\le I\) in the strong sense, and \(p_i=\operatorname{Tr}(\rho A_i)\). Then
\[
 0\le\sum_i\operatorname{Tr}\big[(A_i\otimes A_i)W\big]
   \le (\sup_i p_i)(1-B).
\]
No commutation is required. The coefficient is sharp, for example with \(m\) effects all equal to \(I/m\). Orthogonal projections also attain equality on a tensor product where an auxiliary factor in a pure state gives \(m\) equiprobable projective outcomes.

## Why it works

**CHECKED.** \(W\ge0\) has trace \(1-B\). Add the unused outcome \(I-\sum_i A_i\) when forming a complete ensemble. Put \(C_i=\sqrt\rho A_i\sqrt\rho\) and \(\sigma_i=C_i/p_i\), discarding zero probabilities. Then \(\rho=\sum_i p_i\sigma_i\). The swap trace identity in an orthonormal basis gives exactly
\[
 \operatorname{Tr}[(A_i\otimes A_i)W]=p_i^2(1-\operatorname{Tr}\sigma_i^2).
\]
Pay one factor \(p_i\) at the largest probability among the original outcomes. Then add the nonnegative unused term after removing that factor. The remaining sum is
\[
 \sum_i p_i(1-\operatorname{Tr}\sigma_i^2)
 =1-B-\sum_i p_i\|\sigma_i-\rho\|_{\rm HS}^2.
\]
The series converge by positivity and the bound of one on each density matrix's Hilbert–Schmidt norm. Losing the last nonnegative variance is harmless for this bound. Dropping the entire swap term before estimating could lose an arbitrarily large factor.

## Limits

A bound on the absolute collision probability of two independent samples would give \(\sum p_i^2\) without the factor \(1-B\). The conclusion need not hold for an arbitrary entangled input supported on the antisymmetric subspace. For instance use the equal mixture of two orthogonal normalized wedges, each wholly in one of two orthogonal two-dimensional spaces. The corresponding projective outcomes agree surely although both marginals are fair.

For related but distinct classical label experiments see the library entries label-purity and amplitude-prefix. The latter gives the product Haar obstruction for a whole slice. Below only a single link is projected, with all its spectators left in place.

**CHECKED** [Lean](../work/Collision.lean) and [axiom report](../work/Collision.log) verify the finite rational variance identity and collision bound from the trace constraints, with the unused outcome included. The row parameters are \(p_i,\operatorname{Tr}\sigma_i^2,\operatorname{Tr}(\sigma_i\rho)\). The operator and Wilson arguments, passage to countable ensembles and derivation of the constraints are by hand.

## Tried on

- **CHECKED** Yang–Mills (2026-12-28) — worked as a test of the [crossed gauge projections](crossed-gauge-stars.md). It rules out an additive local estimate that spends a fixed fraction of the allowed global loss at each site. The following comparison is uniform over isotropic, periodic four-dimensional \(SU(2)\) and \(U(1)\) Wilson boxes of even time length and all sides at least four, with common coupling \(\beta\to\infty\). Set \(\rho=T^D/\operatorname{Tr}T^D\) on the gauge-invariant slice as in that entry. Let \(n\) be the spatial volume, \(3n\) its number of links. Write \(r=5/8\) for \(SU(2)\), \(r=1/2\) for \(U(1)\). Let \(\Theta_v\) use random crossings at just vertex \(v\), \(\Theta\) at every vertex. Put \(J_v=\operatorname{Tr}[(I-\Theta_v)W]\), \(J=\operatorname{Tr}[(I-\Theta)W]\). For some \(a_\beta\to0\) independent of the side lengths,
\[
 (1-r)(1-a_\beta)(1-B)\le J_v\le1-B,\qquad
 (1-r^n)(1-a_\beta)(1-B)\le J\le1-B .
\]

  **CHECKED · Local input.** For \(SU(2)\) let \(A\) project onto trivial spin on a specified spatial link \(e\), leaving spectators alone. For \(U(1)\) take any one Fourier projection \(A_k\) on that link. These preserve gauge invariants. In both cases the normalized one-link function has constant modulus one. Uniformly for these projections,
\[
 \operatorname{Tr}(\rho A)\le
 \left(\sqrt{h(E_\epsilon)}+\sqrt{\mu(E_\epsilon^c)}\right)^2 .
\]
Here \(E_\epsilon\) is the event that a fixed spatial plaquette containing \(e\) has cost \(\le\epsilon\), \(h\) the Haar law, \(\mu\) the Wilson slice marginal. Indeed \(\|A\sqrt\rho\|_{\rm HS}^2=\operatorname{Tr}(\rho A)\). Insert the two event indicators between the factors. At every fixed setting of the other links the event has the same Haar probability by invariance. Thus \(\|A1_{E_\epsilon}\|\le\sqrt{h(E_\epsilon)}\) by the rank-one formula on that fiber. The other piece costs \(\|1_{E_\epsilon^c}\sqrt\rho\|_{\rm HS}=\sqrt{\mu(E_\epsilon^c)}\).

  For \(s=\dim G\) use cost \(1-\operatorname{Re}\operatorname{tr}U_p/2\) for \(SU(2)\) and \(1-\operatorname{Re}U_p\) for \(U(1)\). The quaternion or circle coordinate gives \(h(E_\epsilon)=O(\epsilon^{s/2})\). With \(V\) space-time sites, putting every link within \(\beta^{-1/2}\) of identity gives action \(O(V)\) at probability at least \((c\beta^{-s/2})^{4V}\) for some fixed \(c>0\). Thus \(-\log Z=O(V\log\beta)\). Its derivative is the mean total cost and is decreasing by the variance identity. The cost is nonnegative and translation invariant in each orientation, so \(\mu(E_\epsilon^c)=O(\log\beta/(\beta\epsilon))\). Take \(\epsilon=(\log\beta/\beta)^{2/(s+2)}\) to get \(a_\beta=O((\log\beta/\beta)^{s/(s+2)})\).

  **CHECKED · Counting active links.** On a two-copy representation block call a link inactive when both spins are trivial for \(SU(2)\), or both integer charges are equal for \(U(1)\). Let \(L_e\) project onto this condition. The collision bound gives \(\operatorname{Tr}(L_e W)\le a_\beta(1-B)\) in either case, using all the Fourier outcomes for \(U(1)\). At any vertex incident to an active link the local compression is bounded by \(rI\), by the singlet or differing-charge argument in the linked entry. Using one specified incident link proves the \(J_v\) bound. If there are \(k\) active links they meet at least \(k/3\) vertices by degree six. Conditional on the representation labels the vertex factors tensorize. Convexity gives
\[
 \Theta\le r^{k/3}I\le[1-(1-r^n)k/(3n)]I
\]
on that block. Globally \(k/(3n)\) is the operator \(I-(3n)^{-1}\sum_e L_e\). Trace against \(W\) to conclude. These comparisons remain relative even if the true loss vanishes rapidly.

  **CHECKED · Budget.** Once \(a_\beta\le1/9\), the local coefficient for \(SU(2)\) is at least \(1/3\). A single \(J_v\le1/4503\) implies \(1500(1-B)\le B\) by the rational lemma star in the same Lean file. Then \(-\log B\le (1-B)/B\le1/1500\). Four successive rectangular doublings at the same coupling, each using a still-short axis for time, give weights \(8,4,2,1\), hence at most \(1/100\) in total. A single \(J_v>1/4503\) defeats this sufficient allocation. For an axis of weight \(w\), \(wJ_v>1/100\) rules out that box itself.

  **ARGUED · Consequence.** A union bound based on \(\sum_v J_v\) overpays by order \(n\) whenever \(1-B>0\). At a single vertex the two-sided comparison costs only a constant. The swapped term still involves the entire slice. Both groups pass the local comparison, so estimating that term needs extra information. No upper bound of the required strength on \(J_v\) follows.
- **ARGUED** Quantum state testing (2026-12-28) — use as a check on schemes that postselect equal measurement outcomes after projecting two identical inputs onto the antisymmetric sector. An observed conditional probability above the largest single probability rejects the independent identical input model. Untested on data.
