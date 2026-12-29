---
name: Disjoint residual laws under heat-bath updates
does: Turn surviving variation distance into two disjoint laws that remain approximately invariant.
use_when: An overlap lemma only excludes disjoint states and the two candidate evolutions already share substantial mass.
kind: comparison
field: Gibbs sampling
status: proved
checked: CHECKED the normalized variation constant by hand and identified the fiber assumption.
source: https://doi.org/10.5281/zenodo.25651325 pp. 9–10, Proposition 6.2
found: 2026-12-26
---

## Statement

PROVED mechanism. For probability laws \(P,Q\) on a finite product space, let \(d=\|P-Q\|_{\rm TV}>0\) and \(R_\pm=(P-Q)^\pm/d\) be the normalized Jordan parts. For a heat-bath kernel \(K\) replacing a block by a fixed law depending only on its unchanged complement,
\[
 \|R_\pm K-R_\pm\|_{\rm TV}
 \le 2(\|PK-P\|_{\rm TV}+\|QK-Q\|_{\rm TV})/d .
\]
The residuals are mutually singular and \(R_-\le Q/d\). Any stochastic order \(P\ge_{\rm st}Q\) passes to \(R_+\ge_{\rm st}R_-\).

## Why it works

CHECKED. On each exterior fiber \((P-Q)K\) is a scalar multiple of the common conditional law. Its positive and negative parts are separately fixed by \(K\). Compare each to the corresponding initial part, using contraction in \(\ell^1\) of positive part and of \(K\). Triangle inequality gives the displayed factor. For order test increasing functions against \(R_+-R_-=(P-Q)/d\).

## Limits

A general stationary transition need not fix both Jordan parts after one step. The price \(1/d\) matters. In the source a polynomially large surviving distance is contradicted by exponentially accurate update invariance. The entropy dissipation and ordered initial data must be supplied separately.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, open for conditional draws. For a boundary comparison cancel the common measure before propagating the residual through an intervening slab. Check that any update used for the invariance claim is a true conditional draw. No stochastic order for Wilson links is assumed.
