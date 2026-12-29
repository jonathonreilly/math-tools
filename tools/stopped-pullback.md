---
name: Stopping a conformal pullback at either boundary
does: Straightens a local quasiregular map with distortion charged only between first bad visit and stopping.
use_when: A surgery has a protected invariant core and an escape region, with unbounded waiting time before distortion.
kind: construction
field: Complex dynamics
status: proved
checked: CHECKED here, stopping cases and multiplicative loss
source: https://arxiv.org/pdf/2612.41412v1 §2 Lemma 2.1, pp. 6–7 and §6, pp. 16–18
found: 2026-12-26
---

## Statement

PROVED. Let \(W\subset V\subset\mathbf C\) be open, \(Q:V\to\mathbf C\) quasiregular and nonconstant on each component, \(Q(W)=W\). On \(W\) prescribe a \(Q\)-invariant measurable conformal structure of maximal dilatation \(K_0\). Off \(W\) let \(Q\) have dilatation at most \(K_1\) on a measurable \(S\subset V\setminus W\) and one almost everywhere elsewhere in \(V\setminus W\). Every orbit hitting \(S\) must enter \(W\) or exit \(V\) within \(M\) steps from that first hit. There is a global structure agreeing with the prescribed one, invariant almost everywhere on \(V\), of dilatation at most \(K_0K_1^M\). A quasiconformal straightening makes the conjugate holomorphic on the image of \(V\).

## Why it works

CHECKED. Prescribe the Euclidean structure outside \(V\). Pull the terminal structure back for the first hitting time of the core or exterior. On infinite-time points use the Euclidean structure, since these never encounter \(S\). Time drops by one outside the terminal sets, giving invariance. First-hit strata are measurable and inverse images of null exceptions remain null by local quasiregular factorization. Only the last stretch after the first bad visit costs anything. CITED measurable Riemann mapping and Weyl's lemma complete straightening.

## Limits

An almost-sure exit with no deterministic distortion bound need not yield a bounded structure. The construction uses a fixed exit bound before sending local distortion to one. I did not check all the routing and limiting-domain estimates.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no evident use. Neither conformality outside a defect nor a bounded number of subsequent visits is available for the Wilson flow.
