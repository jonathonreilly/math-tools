---
name: Transfer purity from observable dependence and conditional variance
does: Control the complete fourth trace by a coarse two-slice law and the lost variance of its square-root density.
use_when: A finite list of boundary measurements is tractable but projecting away microscopic degrees of freedom could hide many modes.
kind: decay-and-gaps
field: Transfer operators and conditional probability
status: conditional
checked: CHECKED by Codex by hand, with the scaled cell inequality and scalar thresholds checked in Lean 4.33.1
source: https://mathpreprints.org/BKLBZ.GBSDP/ v1 §4.3 pp. 11–12 and https://mathpreprints.org/JWDXX.CGRMH/ v1 §4 pp. 27–28 for inspiration only. New synthesis in coverage.md and work/Compression.lean
found: 2026-12-26
---

## Statement

**CHECKED** conditional synthesis. Let \(K\ne0\) be a nonnegative real Hilbert–Schmidt kernel between standard probability spaces. Sample an endpoint pair with density \(K(x,y)^2/Z,\ Z=\|K\|_2^2\) (pointwise square, Hilbert–Schmidt norm). Write \(\mu,\nu\) for its two marginals and \(p\) for the density of this law relative to \(\mu\otimes\nu\). Discard zero marginal sets. Put \(k=\sqrt p\). Expectations below use the **independent** law \(\mu\otimes\nu\). Observe a feature of each end. Independent randomized channels given each end are allowed, by adjoining independent randomness. Condition on the pair of observations, denoted by \(\mathcal C\). Put
\[
 a=E[k\mid\mathcal C],\quad b=\sqrt{E[k^2\mid\mathcal C]},\quad
 h_c=1-Eb,\qquad t=E(b^2-a^2).
\]
Here \(h_c\) is one minus the affinity of the observed joint law with the product of its observed marginals and \(t\) is the mean conditional variance of the amplitude. For
\(R=\operatorname{Tr}((K^*K)^2)/Z^2\),
\[
 \max\{h_c,t/2\}\le 1-R\le 7(h_c+t).
\]
If \(h_c+t\le 1/10507\), then \(-\log R\le1/1500\).

## Why it works

**CHECKED.** Changing to the two marginal measures turns \(K/\sqrt Z\) into \(k\) by unitary conjugation on the supports. Each row and column has squared norm one. The four-cycle integral \(R\) is at most \(Ek\) since the other three factors contract to the pairing of a unit row and column through an operator of norm at most one. Also \(R\ge\|k\|_{\rm op}^4\ge(Ek)^4\) by testing on constants. Write \(h=1-Ek\). Thus \(h\le1-R\le4h\). Conditional Cauchy–Schwarz gives \(0\le a\le b\), so \(h_c\le h\) and \(t\le1-(Ek)^2\le 2h\).

The cost of replacing the conditional mean by an observable root mean square has a small-denominator problem. Put \(u=1-b,\ d=b-a\). Remove division entirely by the identity
\[
 6\{7[u^2/2+b^2-a^2]-4[u^2/2+d]\}
 =(3u-4d)^2+2d^2+60ad .
\]
Average and use \(Eu^2=2h_c\). Finally \(-\log R\le(1-R)/R\). **CHECKED** in Lean for the integer-scaled polynomial and final rational comparison. The integral and logarithm arguments are by hand.

**CHECKED** way to estimate \(t\). Suppose that conditional on either observed feature the corresponding marginal satisfies a Poincaré inequality with constants \(C_x,C_y\) depending on that feature and gradients along the unobserved directions. Require the relevant rows and columns in the form domains. Tensorization on each product fiber gives
\[
 t\le E[C_x|\nabla_x k|^2+C_y|\nabla_y k|^2]
 =\tfrac14 E_{\rm joint}[C_x|\nabla_x\log p|^2+C_y|\nabla_y\log p|^2]
\]
for smooth positive densities and ordinary gradient forms. The last expectation includes channel randomness. The first inequality follows by conditioning in turn on each end and applying Jensen to the averaged derivative. It suffices to bound these particular conditional variances.

## Limits

No bounded density ratios are required. The unobserved variance cannot be dropped even when the measured endpoints are independent. Signed amplitudes lose phase. This comparison is two-sided up to constants and gives no mass estimate alone. It uses a pair of coarse observations and an orthogonal projection error. The library's slice-affinity entry instead adds conditional affinity losses over successive reveals.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, open.** Take the half-period kernel, measure both slice boundaries by gauge-invariant features and estimate the remaining score difference in physical units. A coarse squared Hellinger distance above the assigned defect already rules out that calibration. The Gaussian check in coverage passes for a massive product uniformly in the number of modes and fails for a single transverse massless mode.
- Uniform mixing for discretized fields (2026-12-26) — **ARGUED, untested.** Try retaining a finite low-frequency band. Reject if the conditional gradient cost diverges on the ultraviolet tail even after subtracting the marginal score.
