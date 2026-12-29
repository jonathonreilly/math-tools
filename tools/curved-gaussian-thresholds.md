---
name: Freezing transverse Gaussian thresholds by rotation
does: Give a dimension-free simultaneous lower bound for many curved rare-event exclusions.
use_when: Threshold shifts have bounded derivatives and are constant along their own test direction.
kind: concentration
field: Gaussian geometry
status: proved
checked: CHECKED by Codex on the resampling cost and scale of the exceptional event
source: https://hexagonmath.org/2612.09567v1 pp. 34–35, Theorem 5.2, (3)–(6)
found: 2026-12-28
---

## Statement

**PROVED.** Given finite \(Y,L\ge0\) and \(\epsilon>0\), for all sufficiently large \(b\) with \(k\bar\Phi(b)=1\), take any \(k\) unit vectors \(u_i\in\mathbb R^n\) and differentiable \(\ell_i\) with \(|\ell_i|\le Y,\ \|D\ell_i\|\le L,\ \ell_i(x+tu_i)=\ell_i(x)\) for all real \(t\). For a standard Gaussian \(X\),
\[
 \Pr\{\forall i,\ u_i\cdot X\le b-\ell_i(X)/b\}
 \ge\exp\left(-k^{-1}\sum_i E e^{\ell_i(X)}\right)-\epsilon .
\]
No angular separation is assumed.

## Why it works

**CHECKED.** Rotate to \(Z=X\cos\theta+X'\sin\theta\) with an independent copy and \(\theta=2/\sqrt b\). Freeze \(\ell_i(Z)\) at \(X\). The two normal coordinates are independent of the transverse data. The cost per event is at most \(e^Y\phi(b)L\theta/b\) by integrating the derivative along the rotation, whose velocity is an independent Gaussian at each angle. Summing costs \(O_{Y,L}(b^{-1/2})\). Except with probability \(\le k\bar\Phi(b+1/2)\le e^{-b/2}\), the conditional thresholds for \(X'\) are all at least \(\sqrt b/4\).

**PROVED.** Apply the straight high-threshold comparison of Theorem 5.1 conditionally, then Jensen. Resampling the normal coordinate restores each marginal tail. The uniform tail ratio at displacement \(-\ell/b\) tends to \(e^\ell\) for bounded \(\ell\).

## Limits

I did not rederive the straight comparison. A bound on the derivative alone does not license freezing when normal dependence remains. The error is additive.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — Untested as a weak-field exclusion estimate. Whiten a Gaussian shell and check whether each nonlinear cutoff is transverse to its own normal with cutoff-independent bounds. A fixed intensity gives only order-one survival. The Wilson density and the abelian comparison still need separate estimates.
