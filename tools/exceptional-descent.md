---
name: Signed inclusion–exclusion with a growing auxiliary parameter
does: Obtain power decay from cancellation on a fixed fraction of assignments while controlling exceptional products at shorter scales.
use_when: The full law has a useful norm, deleting rare pieces destroys it, and the auxiliary data grow under restriction.
kind: multiscale
field: Additive combinatorics
status: proved
checked: Codex checked the product expansion and derived an abstract induction allowing variable successors.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Power-Saving-for-Polynomial-Differences-at-Prime-Arguments-October-5-2026/prime-argument-polynomial-differences.pdf (§7, recurrence and induction) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Power-Saving-for-Polynomial-Differences-at-Prime-Arguments-October-5-2026/build/sections/descent.tex#L335-L470
found: 2026-12-28
---

## Statement

PROVED in the companion recurrences. CHECKED abstraction. Let \(Y_l(N)\ge0\) for positive integers \(l,N\), with \(Y_l(N)\le C_\epsilon N^\epsilon\) for every \(\epsilon>0\) uniformly in \(l\). Fix \(k,\zeta,\sigma>0\), integer \(M>1\), \(0<\rho_*\le1\). For all sufficiently large \(N\) and \(l\le N^\zeta\), suppose
\[
 Y_l(N)\le C N^{-\sigma}+(1+u_N)
 \left[(1-\rho)Y_{lM}(n_0)+\rho\sum_B\eta_B Y_{lM q_B}(n_B)\right]
\]
where \(0\le u_N=o(1)\), \(\rho_*\le\rho\le1\), the sum is finite, \(q_B\ge1\) integral, \(\eta_B\ge0,\ \sum_B\eta_B q_B\le1/4\), and \(N/(M q_B)^k\le n_B<N\) for all successors including \(q_0=1\). All data may vary subject to those uniform bounds. Then \(Y_l(N)\le C' l^{2a/\zeta} N^{-a}\) for any \(0<a<\sigma\) with \(s=(k+2/\zeta)a\le1\) and \(M^s(1-3\rho_*/4)<1\).

## Why it works

For \(l>N^\zeta\) the trial bound covers \(N^a\). Else induct on \(N\) simultaneously for every \(l\). Each successor costs at most \((M q_B)^s\) relative to the trial value. Hence the coefficient is at most \((1+u_N)M^s(1-3\rho_*/4)\), leaving fixed slack for the additive term. Small \(N\) are uniform by the subpower assumption.

PROVED mechanism in the paper. On good assignments bound the product of trimmed laws by cancellation. Expand the difference from the full product as
\[
 \sum_{B\ne\varnothing}(-1)^{|B|+1}
 \bigotimes_{p\in B}\varepsilon_p\ \otimes\!
 \bigotimes_{p\notin B}\mu_p,\qquad 0\le\varepsilon_p\le\mu_p .
\]
After conditioning on \(B\) the untouched coordinates retain the full law. With masses at most \(p^{-4}\), \(q_B=\prod_{p\in B}p\), the weighted sum is at most \(\prod_{p\ge P}(1+p^{-3})-1\) for a sufficiently large cutoff \(P\). Large products above \(N^\tau\) cost \(O(N^{-\tau})\) before moment losses. For [squares §§8–9](https://github.com/openai/math/blob/25d68c071b/preprints/A-power-saving-for-square-difference-free-sets-September-24-2026/paper.pdf) one gets an ordered edge on the 24-cycle unless all its independent interval choices coincide, of probability at most \((\max_i w_i)^{23}\) for interval masses \(w_i\).

## Limits

No absolute comparison of signed integrands by dropping exceptional configurations. The remaining laws must support the scale estimate after conditioning. A loss bounded away from one may consume the contraction. This does not check the arithmetic estimates producing the recurrence.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, open. For a proposed exact block comparison, expand rare failures while leaving untouched blocks in the original law. Test whether the sum of conditional costs times the induced scale factors stays below the cancellation gain. Independent per-plaquette errors of fixed size give a product growing with volume, which fails immediately. A group-sensitive good branch remains necessary.
- Quantitative polynomial recurrence (2026-12-28) — ARGUED, test a simultaneous family by tracking its parameter growth separately. If the good fraction decays to zero, this fixed exponent argument fails.
