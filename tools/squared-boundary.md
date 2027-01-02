---
name: Boundary loss for a squared product projection
does: Prices failed tests by the outer layer of a truncated orthogonal expansion.
use_when: Independent rare failures have known local odds but a full expansion costs too much.
kind: comparison
field: Sieve theory
status: proved
checked: Codex rederived the identity for arbitrary coefficients. Lean checks two tests with arbitrary integer coefficients.
source: https://github.com/jrusakie/erdos-675/blob/5894d927f5795fdaa49517155d4dd8c79fbf459b/675-squarefree.pdf pp. 6–8, Lemma 5 and §§4.2–4.3
found: 2026-12-26
---

## Statement

**PROVED** Let \(I_p\) be finitely many independent indicators with \(\rho_p=\Pr(I_p=1)<1\). Set \(z_p=\rho_p/(1-\rho_p)\), \(\psi_p=(\rho_p-I_p)/(1-\rho_p)\), and use products for subsets with empty product one. For a down-set \(\mathcal D\) of subsets put \(F=\sum_{S\in\mathcal D}\psi_S\), \(W=\sum_{S\in\mathcal D}z_S\). Then
\[
 EF^2=W,\qquad E[I_p F^2]=\rho_p\sum_{\substack{S\in\mathcal D,\ p\notin S\\S+p\notin\mathcal D}}z_S.
\]
If the latter losses summed over \(p\) are below \(W\), the nonnegative weight \(F^2\) puts positive mass on avoiding all tests. The signed polynomial \(F^2(1-\sum I_p)\) can certify this on a different probability space when the mean comparison error is smaller than the surplus.

## Why it works

**CHECKED extension** For any real coefficients \(c_S\), \(F_c=\sum c_S\psi_S\) has second moment \(\sum z_S c_S^2\). On a hit, \(\psi_p=-1\), so
\[
 E[I_p F_c^2]=\rho_p\sum_{S\not\ni p}z_S(c_S-c_{S+p})^2 .
\]
Pair the terms first, then use orthogonality of the other coordinates. Down-set indicators leave only the outer layer. The normalized masses \(z_S/\sum_T z_T\) are exactly the independent random subset law with inclusion probabilities \(\rho_p\). Thus a logarithmic period budget can use a tail bound for a sum of independent costs.

## Limits

Pointwise cancellation survives dependence, orthogonality generally does not. In another law use the Gram matrix of the remaining monomials weighted by \(I_p\). A large eigenvalue in an irrelevant direction need not matter. [Forest.lean](../work/2026-12-23/b02/Forest.lean) checks the two-test identity with second odds \(p/q\) after clearing denominators, and the extra Gram terms for two dependent signs. The paper bounds the expanded period errors separately. I did not replay its complete asymptotics.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED the independent replacement fails. All proper swap means vanish uniformly as the bare coupling becomes weak, leaving a potentially order-one complement contribution in the square. See [the parity calculation](../coverage/2026-12-23.md). ARGUED keep complement pairs together in a [two-time trial](separated-swaps.md) and test the relative error. That bound remains open.
- Erdős 675(iii) (2026-12-26) — PROVED application to power-free returns. The square doubles the logarithmic support cost.
