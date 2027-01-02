---
name: Detecting and propagating the first change in a hierarchy of beliefs
does: Locate the first revised joint forecast and pass its squared change to all other observers in one more order.
use_when: An observation retains old information while changing the objects others predict.
kind: local-to-global
field: Bayesian hierarchies
status: proved
checked: CHECKED by Codex by the conditional square identity and the joint independence test
source: https://hexagonmath.org/2612.09493v1 §§10.1–10.3 pp. 44–46, Theorems 10.1 and 10.3
found: 2026-12-29
---

## Statement

PROVED, common-prior form. Use a finite set of players, compact metrizable state and type spaces and a joint probability for nature and old and new types \(V_i,U_i\). Nature is unchanged and \(V_i=r_i(U_i)\) for continuous \(r_i\). Require full support of each type marginal and continuous versions of the joint conditional belief laws. First-order beliefs are laws of nature given own type, and order n+1 beliefs are laws of nature together with the opponents' order-n beliefs given own type, separately before and after.

Let \(D_i^n\) denote the old object being predicted at order n. The first order with a changed belief at some type is the least n with a nonzero conditional covariance
\(\mathrm{Cov}(\phi(D_i^n),g(U_i)\mid V_i)\)
on a set of positive probability for some i and continuous tests. Exactly the players with witnesses change there. Every remaining player changes at the next order on a set of positive probability.

## Why it works

Before the first change the objects agree. Write \(M'=E[\phi(D_i^n)\mid U_i]\), \(M=E[\phi(D_i^n)\mid V_i]\). A discrepancy gives a test g equal to the continuous difference as a function of the new type. Averaging its covariance gives \(E(M'-M)^2=E(M')^2-E M^2>0\) by recall and full support. Conversely equality gives zero covariance for every g. Each other player forecasts i's law at the next order, so can test the square of its integral against \(\phi\). Averaging that player's forecast recovers the same positive increment by the common prior.

## Limits

Use joint objects. Marginal forecasts can miss dependence. Once a lower object changes, the original covariance alone need not detect later changes. No uniform size or every-type conclusion. I did not check the general continuous posterior construction.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. Open as a test of lost information in a blocking step. Compare a gauge-invariant conditional mean of a long loop before and after adding the discarded boundary data. Its squared increment vanishes exactly when that prediction is already measurable. Nonzero loss is compatible with a gap, and the identity gives no rate.
