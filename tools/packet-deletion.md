---
name: Childwise packet deletion in a common isometric chart
does: Suppress cross-child interference by assigning one child per phase-space box and charging the discarded centers to matchings.
use_when: Many wave packets interfere, but only a few disjoint cross-family pairs can have nearby centers.
kind: multiscale
field: Harmonic analysis
status: proved
checked: CHECKED by Codex by a maximal matching argument and direct norm expansion
source: https://mathpreprints.org/VNTSF.DSBSG/ v1 §6.2 pp. 27–29 Lemma 6.2 and equations (6.9)–(6.11)
found: 2026-12-26
---

## Statement

**PROVED** in the spherical packet construction. **CHECKED** discrete version. Let \(V:\mathcal H\to L^2(X)\) be an isometry and partition \(X\) into boxes. Each packet center belongs to one box and one child. Within each box select the most populous child, using any tie rule. If every matching of centers from distinct children within common boxes has size at most \(M\), at most \(2M\) centers are unselected. For finitely many child inputs \(g_C\), multipliers \(0\le b_C\le1\), write \(D_C\) for the union of boxes won by \(C\). Assume
\(\sum_C\|1_{X\setminus D_C} b_C Vg_C\|_2\le e\).
Then for every \(a>0\),
\[
 \|V^*\sum_C b_C Vg_C\|^2\le
 (1+a)\sum_C\|g_C\|^2+(1+1/a)e^2 .
\]

## Why it works

**CHECKED.** A maximal matching leaves unmatched centers of only one color per box, hence at most the winner's count. The retained pieces are disjoint. Apply contraction of \(V^*\), triangle inequality on tails and weighted squaring.

**PROVED** in the paper, a common parent modulation, angular windows with sum of squares one and square-root Jacobians make \(V\) isometric by Plancherel. In each cap Fourier chart delete enlarged boxes for losing children. Convolve their indicators with a nonnegative unit-mass Schwartz kernel at scale \(K\) with Fourier support of radius \(1/K\). The resulting mask costs radial support enlargement at most \(1/K\) and leaves rapidly small tails at distance \(K^2\). Bounded overlap of enlarged boxes costs a fixed factor in extracting a matching. The common chart is essential to the disjointness.

## Limits

The matching hypothesis is a substantive incidence estimate. Counting directions alone gives no \(L^1\) bound without packet size control. I did not check Proposition 5.3, the whole amplitude induction or the claimed smoothing endpoint.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct use.** A gauge projection can mix the assigned boxes. Without a common isometry and a cross-child incidence saving the deletion can cost the entire signal.
- Critical local smoothing (2026-12-26) — **ARGUED, untested.** Sum the scale costs at equality before claiming an endpoint estimate. Any persistent per-scale error can give logarithmic loss.
