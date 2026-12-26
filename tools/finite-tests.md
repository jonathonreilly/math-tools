---
name: Finite boundary tests before averaging a random supremum
does: A bounded finite expansion of collar laws turns pointwise second moments into a moment of a supremum with a controllable remainder.
use_when: The observable is chosen after the disorder but the buffer and the test configurations can be chosen first.
kind: local-to-global
field: Quenched planar Ising renormalization
status: proved
checked: CHECKED by Codex — checked covering, order of suprema and closure by hand. Lean checked the conditional per-cell covariance argument under Tried on. The finite soft replacement used as input was not reproved.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Logarithmic-Relative-Fluctuations-in-the-Weakly-Disordered-Planar-Ising-Model-October-5-2026/build/sections/reference.tex#L423-L481 §2, testing averaged functions | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Logarithmic-Relative-Fluctuations-in-the-Weakly-Disordered-Planar-Ising-Model-October-5-2026/build/sections/norms.tex#L266-L381 §4, closing two moment estimates | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/SLE3-universality-for-weak-finite-range-Ising-interactions-September-23-2026/build/sections/03-transfer.tex#L100-L289 §3, alternative smoothing | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conformal-universality-of-bulk-Ising-correlations-under-weak-interactions-September-23-2026/build/sections/buffers.tex#L321-L374 §3, finite soft weights used in row 03
found: 2026-12-22
---

## Statement

**PROVED with a CITED approximation input.** Let \(P_\tau\) be probability laws on a finite inner state space indexed by nonempty finite outer configurations. Suppose fixed probability laws \(U_1,\ldots,U_m\) and real vectors \(\|c(\tau)\|_1\le C\), \(C>0\), satisfy for every bounded \(F\)
\[
 |P_\tau F-\sum_i c_i(\tau)U_i F|\le\eta\|F\|_\infty/4.
\]
For \(\eta>0\) one can choose \(N\le(1+8C/\eta)^m\) actual configurations independent of \(F\) such that
\[
 \sup_\tau|P_\tau F|\le\max_{k\le N}|P_{\tau_k}F|+\eta\|F\|_\infty .
\]
For a random function \(F\) with finite \(L^q\) norm of the sup, \(1\le q<\infty\), the corresponding \(L^q\) bound has first term \(N^{1/q}\max_k\|P_{\tau_k}F\|_{L^q}\). The number is uniform in mesh if the coefficient budget and dimension are. Actual tests can depend on mesh. They can also be used after subtracting the same random scalar from every evaluation.

## Why it works

**CHECKED.** A maximal \(\eta/2\)-separated subset of occupied coefficient vectors covers them. Disjoint \(\ell^1\) balls of radius \(\eta/4\) bound its size by \((1+4C/\eta)^m\), even slightly better than the displayed allowance. Every law differs from its representative by at most two approximation errors plus the coefficient distance, in the dual sup norm. Bound a maximum to power \(q\) by the sum of powers. There is no union bound over the original boundary.

**PROVED / CITED.** In row 03 a bounded collar density is approximated against all inner tests by finitely many normalized soft weights from the pure model. Sum the short random inputs in the same inner square first. In the high moment \(p>2\), nearby occurrences form connected groups. For independent groups of sizes \(k<p\), use \(\|X\|_k\le\|X\|_2^{2(p-k)/(k(p-2))}\|X\|_p^{1-2(p-k)/(k(p-2))}\) when \(k\ge2\), and \(\|X\|_1\le\|X\|_2\) otherwise. Thus multiple groups spend some second moment. One connected group has only one freely located root, giving \(L^{2/p}\) against attenuation \(L^{-1}\) up to local shape factors at block ratio \(L\).

**CHECKED.** For schematic normalized bounds \(B'\le B/8+A B_2+r,\ B_2'\le D+\epsilon B+r\) with nonnegative terms, the combination \(B+4(1+A)B_2\) contracts up to \((1+4(1+A))r+4(1+A)D\) if \(\epsilon\le1/[16(1+A)]\). Fix \(L\) and \(A\) first. Choose test accuracy next to make \(\epsilon\) that small. The large factor \(\sqrt N\) enters \(D\), outside the contraction coefficient.

## Limits

**CHECKED.** Pointwise moment bounds alone fail. For a uniformly random singleton among \(n\) points, each coordinate indicator has second moment \(1/n\) and the maximum is one. A net chosen after the random field can select precisely that point.

## Tried on

- **ARGUED · SU(2) (2026-12-22), open, priority.** Approximate opposite-slice conditional laws in *average* TV by \(N\) reference laws. For each reference take the event on which its density exceeds the slice marginal density. If the opposite-slice correlation form is positive semidefinite, its diagonal covariances on these \(N\) events, summed, plus four times the mean approximation error bound the TV distance of the joint law to the product. Write \(C\) for this covariance, \(A_i\) for the tests, \(B_i\) for the disjoint first-slice selector events, \(d\) for joint-to-product TV and \(\epsilon\) for mean row error. Then \(d\le\sum C(B_i,A_i)+2\epsilon\). Positivity bounds twice the sum by \(\sum C(A_i,A_i)+\sum C(B_i,B_i)\). The latter sum is at most \(d\) because the selectors agree on one event. Test for an omitted winding or spectator bit before using any proposed dictionary. The paper supplies neither Wilson input.
