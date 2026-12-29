---
name: Pathwise steering at logarithmic expected cost
does: Confine every trajectory to a shrinking terminal target using cheap mean controls and emergency inward steps.
use_when: Discarding a single bad path would invalidate a construction, but the budget is charged only in expectation.
kind: multiscale
field: Stochastic control in tensor complexity
status: proved
checked: CHECKED by Codex — recomputed the interior cancellation, near-wall drift and order of limits. The paper's numerical barriers were not replayed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Complex-Matrix-Multiplication-Below-2.258-and-Rectangular-Bounds-September-24-2026/Complex-Matrix-Multiplication-Below-2.258-and-Rectangular-Bounds-September-24-2026.pdf §5, shrinking-corridor lemma and lower-test proof
found: 2026-12-26
---

## Statement

**PROVED.** In a finite-dimensional Euclidean space fix a finite alphabet of increments \(|X|\le B\), \(B>0\). At each step one may select, for every \(|m|\le m_0\) with \(m_0>0\), a law on the alphabet of mean \(m\), cost at most \(|m|^2/2\), with \(\mathbb E|X|^2\to\tau\) as \(m\to0\). For every unit \(u\) one can also select a deterministic increment with \(u\cdot X\le-\kappa\) at cost at most \(C_*\), for fixed \(\kappa>0,\ C_*<\infty\).

Fix \(c,C_y,\eta>0\). There is \(K_\eta\) independent of \(L\) such that for each integer \(L\ge2\), for all sufficiently large \(n\) depending on \(L\), and all \(|y|\le C_y\sqrt n\), an adaptive finite tree gives
\[
 \Big|\sum_{t=1}^n X_t-y\Big|<w=c\sqrt n/L
 \quad\text{on every supported path},\qquad
 \mathbb E\sum_t c_t\le(\tau+2\eta)\log L+K_\eta .
\]

## Why it works

**CHECKED.** With displacement \(e=\sum X-y\), remaining steps \(r\), set \(s=r+w^2/D^2,\ R=D\sqrt s,\ \delta=R-|e|\). Use
\[
 J_s(e)=|e|^2/(2s)-a\log(1-|e|^2/R^2).
\]
Take \(d_0\ge16B,\ d_0m_0\ge1024B^2\), then \(a\ge1024B^2\) so \(a\log(1+\kappa/(8d_0))\ge2C_*+2\), then \(D>2C_y+1,\ D\ge B,\ aB^2/D^2<\eta/4\). For \(\delta\ge d_0\) choose mean \(-\nabla J_s\) truncated in norm at \(m_0\). Otherwise take the inward step. The wall moves by \(o(1)\) uniformly for fixed \(L\). Every soft outcome is safe, and the hard step increases clearance by at least \(\kappa/4\).

For \(t=|e|^2/R^2\) bounded away from one, Taylor expansion of cost plus expected potential change, multiplied by \(s\), gives the noise \(\tau/2+o(1)\) plus terms bounded by
\[
 -\frac{at}{1-t}-\frac{2a^2t}{D^2(1-t)^2}
 +\frac{aB^2}{D^2(1-t)}+\frac{2aB^2t}{D^2(1-t)^2}.
\]
The last term is absorbed by the second, and the remainder is at most \(aB^2/D^2\). Near the wall with \(\delta\ge d_0\), \(|m|\sim\min(m_0,a/\delta)\). Expand the log using \(-\log(1-z)\le z+2z^2\) for \(|z|\le1/2\), with \(z=(D^2+2e\cdot X+|X|^2)/(R^2-|e|^2)\). The leading decrease \(a|m|/\delta\) pays half that for control and \(20aB^2/\delta^2\) for noise, since \(\delta|m|\) is asymptotically at least \(1024B^2\). Inside the last strip the log drop pays the hard cost. These cases give a uniform upper bound \((\tau/2+\eta)/s\) per step by subsequences. Telescope and use \(\log(1+D^2L^2/c^2)\le2\log L+O(1)\).

## Limits

The guarantee is pathwise only for the position. Neither the total cost on every trajectory nor a common minimum horizon for all \(L\) is asserted. The tensor application earns about \(\log L\) in label entropy, so it needs \(\tau<1\) before choosing the accuracy.

## Tried on

- **ARGUED — SU(2) Wilson theory (2026-12-26), open for coarse variables.** Try to steer a normalized block fluctuation at a seam and pay for conditioning by relative entropy. The quick test is the minimum conditional mass of a fixed inward cap. A deterministic point costs infinite entropy for a nonatomic law. For a set of mass \(p\) the minimum is \(-\log p\). See coverage for a Wilson test that rules out uniform microscopic forcing.
- **ARGUED — Online vector balancing (2026-12-26), untested.** Check that available signs supply an inward component in every direction even after conditioning on the current vector. A single vector orthogonal to the error defeats that worst-case premise.
