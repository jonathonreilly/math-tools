---
name: One nonlinear distortion controls a supremum
does: Bounds the risk of an absolute value uniformly over an envelope with no common strict concavity constant.
use_when: Each individual estimate degenerates near a linear member but all estimates share one error term.
kind: bound
field: Probability and risk measures
status: proved
checked: CHECKED by Codex for the two coupled bounds and midpoint constant. The general representation theorem is cited only.
source: https://doi.org/10.5281/zenodo.25652694 v53.41 archive, proofs/open-problems-solved/huang-wang-2026-folding-score-law-invariant/PROOF.md, Steps 1–4
found: 2026-12-26
---

## Statement

PROVED for the following explicit envelope. Let \(H\) be a set of increasing (nonstrict), concave functions on \([0,1]\) with endpoints \(0,1\), containing \(h_0\ne\mathrm{id}\). Write \(g_h(t)=1-h(1-t)\). For bounded real \(X\) put
\[
\rho_h(X)=\int_0^\infty [h(\Pr(X>x))-g_h(\Pr(-X>x))]\,dx,\qquad
\rho=\sup_{h\in H}\rho_h .
\]
Writing \(u=h_0(1/2)>1/2\) and \(M=\max(\rho(X),\rho(-X))\),
\[
\rho(|X|)\le\left(2+\frac{2u+1}{2u-1}\right)M .
\]

## Why it works

CHECKED. Concavity gives subadditivity for arguments summing to at most one, and \(g_h(t)\le t\le h(t)\). Therefore each folded risk is at most the sum of the two positive integrals, hence at most \(2M+E|X|\). Pay the last term once with \(h_0\). Denote its positive integrals for \(X,-X\) by \(A,B\). The ratio \(g_{h_0}/h_0\) is nondecreasing since the numerator divided by \(t\) increases and the denominator divided by \(t\) decreases. Evaluate it at \(z=\Pr(X\le0),1-z\) to get \(a,b\), handling one-sign variables directly. Then \(A\le M+aB,\ B\le M+bA\). One ratio is at most \(c=(1-u)/u\), both at most one. Thus
\(E|X|\le A+B\le(3+c)M/(1-c)\).

## Limits

CITED only for a representation of general risk measures by such an envelope. With just the mean, centered nonconstant \(X\) disproves any finite bound. The constant need not be optimal.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, no direct use. A signed error controlled by one witness would be useful only if the same reference measure and a midpoint margin persisted at every cutoff. Neither is supplied by normalized Wilson traces.
