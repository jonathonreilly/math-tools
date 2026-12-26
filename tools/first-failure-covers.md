---
name: Summable covers from first failed scales
does: Upgrade a geometric family of failure estimates to zero Hausdorff measure with a logarithmic gauge.
use_when: A defect has a summable scale decomposition but the same scale can be charged by many different starting radii.
kind: multiscale
field: Supercritical surface quasi-geostrophic equation
status: proved
checked: CHECKED by Codex by summing in the opposite order and testing both endpoint exponents
source: https://hexagonmath.org/2612.08305v1 §7, cost of a first failure, with §§3–5 for the moving criterion
found: 2026-12-26
---

## Statement

PROVED, covering step isolated. Let \(0<\mu<1,\ 0<a<\eta,\ 0<c\le1,\ \kappa<2,\ d>0\). For every large integer \(m\) suppose a set has a countable cover grouped by \(j\ge0\) with \(\epsilon_{mj}=c\mu^{a(m+j)-\eta j}<1\). In group \(j\) diameters are between \(c_1\mu^{m+j}\) and \(c_2\mu^{m+j}\) for fixed positive constants. Suppose their summed \(d\)-th powers are at most
\(C\epsilon_{mj}^{2-\kappa}G_{m+j}\), with \(G_n\ge0,\ \sum G_n<\infty\) independent of \(m\). Then \(\mathcal H^g=0\) on this set for \(g(r)=r^d W(\log(1/r))\), where \(W:[1,\infty)\to[1,\infty)\) is nondecreasing, \(\log W(t)=o(t)\), \(\int_1^\infty dt/W(t)=\infty\), and \(g\) is nondecreasing near zero.

## Why it works

CHECKED. At fixed \(n=m+j\), sum backwards from the largest allowed \(j\). The multiplier costs at most \(1/(1-\mu^{\eta(2-\kappa)})\). Thus the cover costs \(C_m\) in power \(d\) are summable. Also \(j\le(am+\log c/\log\mu)/(\eta-a)\), so gauge cost is at most \(C_m W(C'm)\) for large \(m\). Its liminf must be zero by the divergent reciprocal sum.

PROVED application. For \(2/3<\beta<1\) choose \(2-2\beta<b<\beta\), \(a=1-\beta,\ d=5-3\beta,\ \kappa=(2-b)/\beta\). Weight the integrable pair energy at displacement \(h\) by \(1_{|h|\le32R}(|h|/R)^{\beta-b}\), \(R=\mu^n\). Summing at fixed \(h\) gives a geometric series. A failed test consumes at least a constant times \(R^{2+2a}\epsilon^{\kappa-1}\) on a moving tube. Covering it costs at most a constant times \(R^{2+2a}\epsilon\). Bounded overlap gives the stated ratio.

## Limits

At \(b=\beta\) summability of the weighted energy can fail. At \(b=2-2\beta\) the repeated-charge bound disappears. At \(\beta=2/3\) no open interval remains. I checked the counting argument, not the PDE oscillation and velocity estimates or formalization. A liminf over covers only controls a subsequence.

## Tried on

- Yang–Mills (2026-12-26) — Test whether a common nonnegative, bulk-subtracted Wilson defect has a summable scale integral. The estimate would need a fixed physical side on the selected subsequence. Reject if each cutoff uses a new budget or if the multiplicity has exponent zero. Untested, no such energy identified.
- Three-dimensional Navier–Stokes regularity — For logarithmic improvements of partial regularity, look for the spare exponent before optimizing the covering lemma.
