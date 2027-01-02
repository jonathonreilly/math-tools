---
name: Recovering the critical variation in restricted path transforms
does: Decide exactly when a restricted family of increment Laplace transforms determines a Hölder path law.
use_when: Small-cell interpolation recovers low degrees but leaves an order-one accumulated error at the critical exponent.
kind: rigidity
field: Probability and inverse problems
status: proved
checked: CHECKED by Codex · verified the critical pulse order, collision error and tensor recovery, not the drift reconstruction
source: https://hexagonmath.org/2612.09609v1 · §2, degree theorem and reading the error, §3 for the negative direction
found: 2026-12-29
---

## Statement

PROVED. Let \(0<\alpha\le1,\ m\ge1\), \(0\in S\subset\mathbb R^m\) spanning, and \(d\) the least degree of a nonzero real polynomial vanishing on \(S\), or infinity. For finite positive Borel measures on continuous \(\mathbb R^m\) paths on \([0,1]\) starting at zero with Hölder seminorm bounded by a common \(B>0\), the data
\[
 \int\exp\!\left(\sum_I p_I\cdot\Delta_I X\right)d\rho(X)
\]
over all finite partitions and \(p_I\in S\) are injective on this class iff \(\alpha d\ge1\). Below threshold even mutually singular probabilities can agree. For nonnegative integer vectors of coordinate sum at most \(r\ge1\), triangular binomial interpolation gives \(d=r+1\).

## Why it works

PROVED. For finite \(k=d\) interpolate through degree \(k-1\) at a unisolvent subset, using products on distinct dyadic cells. Above threshold the log error is \(O(h^{k\alpha-1})\), and for infinite degree just choose \(k>1/\alpha\). At equality retain a weak-star limit \(Q\) of \((\Delta X)^{\otimes k}/h\) in the joint law. The known exponent for general fixed dyadic \(p\) becomes \(L_p=\sum p_I\cdot\Delta_I X-\int R(p):Q\), with \(R\) the degree-\(k\) interpolation residual of \(p^{\otimes k}/k!\).

CHECKED. Only after this limit, add a pulse \(\delta^{-1/k}z\) on a cell of length \(\delta\). Its effect is \(z\cdot v-z^{\otimes k}:\bar Q/k!+O(\delta^{1/k})\), \(|v|\le B\). Integrating products of pulses discards at most \(\binom l2\delta\) volume for \(l\) cells. Bounded moments recover the joint random measures of these exponentials under the tilt \(e^{L_p}\) after a second subsequence. With \(nz\) the log of their time density divided by \(n^k\) isolates the tensor since the remaining log is bounded by \(nB|z|\). Polarize, undo the tilt and recover unrestricted transforms.

## Limits

The second limit uses strong \(L^1\) for the now fixed law of \(Q\). No simultaneous growing tests in the original interpolation. I did not verify the entire signed construction or the separate geometric and infinite-time identification steps.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · No direct upgrade of a scalar Yang–Mills hierarchy. The required spanning family of sources and deterministic Hölder ball for continuum fields have not been supplied. A direction invisible to all probes kills this application.
