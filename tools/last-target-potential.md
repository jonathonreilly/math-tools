---
name: "Cover cost corrected at the last target"
does: "Bound an entire group's extra cover time by two entry costs and obtain a half-tour bound."
use_when: "Ordinary cover times are asymmetric but the commute metric has short tours or narrow corridors."
kind: bound
field: "Reversible Markov chains"
status: proved
checked: "CHECKED by Codex. Recomputed the potential sign, stopped marginal and two-target identity for the unscaled chain."
source: "https://hexagonmath.org/2612.07424v1 §2, marginal costs lemma and tour corollary, §5 crossing argument"
found: 2026-12-28
---

## Statement

**PROVED.** In a finite irreducible reversible discrete-time chain with law \(\pi\) at stationarity, let \(H_y\) be the first hit including time zero, \(h(x,y)=\mathbb E_x H_y,\ r(x,y)=h(x,y)+h(y,x),\ p(y)=\sum_z\pi_z r(y,z)\). From start \(x\) let \(C_A\) be the time all targets in \(A\) have been visited and \(V_A\) the last target. For the empty set use \(0,x\). Put
\[
 F_x(A)=2\mathbb E_x C_A-\mathbb E_x p(V_A)+p(x).
\]
It is increasing and submodular. Writing \(\Delta_x(S\mid A)=F_x(A\cup S)-F_x(A)\), for nonempty \(B\subseteq A\cup\{x\}\),
\[
 \Delta_x(S\mid A)\le\max_{u\in B}\Delta_u(S\mid B),\qquad
 \Delta_x(\{y\}\mid A)\le [r(a,y)+r(b,y)-r(a,b)]/2
\]
for \(a,b\in A\cup\{x\}\). Thus any closed tour visiting \(x,A\) costs at least \(2F_x(A)\) in \(r\).

## Why it works

**CHECKED.** With conductances \(\pi_iP_{ij}\), the reversible hitting identity is \(2h(v,y)=r(v,y)+p(y)-p(v)\). At \(C_A\) the conditional marginal is therefore exactly \(1_{\{H_y>C_A\}}r(V_A,y)\). If an extra unseen \(z\ne y\) is required first, it becomes
\[
 \Pr_v(H_z<H_y)r(z,y)=[r(v,y)+r(z,y)-r(v,z)]/2\le r(v,y)
\]
by the voltage identity. This proves diminishing returns. Shrink the old set to \(B\), stop at its first hit and cancel the common prefix. The targets still unseen form a subset of \(S\). Taking \(B=\{a,b\}\) gives the insertion cost exactly from either endpoint. Sum insertions in cyclic order.

## Limits

For a singleton \(F_x(\{y\})=r(x,y)\). Omitting the last-point term would retain the asymmetry of \(h\). The expected increase for either ordinary cover or cover followed by return is at most the corrected marginal. I did not check the subsequent resistance-space compactness, local-time bounds or extremal constants.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED.** No direct use. An auxiliary heat-bath cover time estimates a different clock. A physical transfer comparison would be needed even before testing cutoff dependence.
