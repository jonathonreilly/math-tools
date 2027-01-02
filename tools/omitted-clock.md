---
name: Compensated Poisson factors with one constraint omitted
does: Cancels the first-order drift of sampling weights under hard incidence caps.
use_when: A single saturated constraint could erase an entire monitored sum.
kind: concentration
field: Probabilistic combinatorics
status: proved
checked: Codex differentiated the truncated series and recovered the self-hit and pair errors.
source: https://github.com/jrusakie/erdos-1159/blob/f7e329a5fd51341bcd0687097e6009bf3b8f4945/1159.pdf pp. 2–4, §§3–5, equations (1), (4)–(7)
found: 2026-12-26
---

## Statement

**PROVED** (first-order form). In a finite linear incidence system (two lines meet in at most one point), pick at most one fresh point \(y\) per step with probability \(\lambda_y\Delta\), nonnegative rates summing to at most \(1/\Delta\). A monitored line \(K\) has load \(j_K\le b\), integer cap \(b\ge1\), clock \(z_K\ge0\), speed \(a_K\ge0\). Define \(P_n(z)=\sum_{i=0}^n z^i/i!\), \(P_{-1}=0\), \(F_j=P_{b-j-1}/P_{b-j}\), \(d_j=1-F_{j+1}/F_j\) for \(j<b\), \(d_b=0\). Require \(\sum_{y\in K}\lambda_y=a_K F_{j_K}(z_K)\), and reduce each clock by \(a_K\Delta\) without crossing zero.

For \(x\) unpicked let \(W\) be the product of factors through \(x\), optionally omitting one line \(R\), set to zero after picking \(x\). At positive weight, writing \(I\) for included lines and \(D_x=\sum_{K\in I}d_{j_K}(z_K)\),
\[
 \mathbb E[\Delta W\mid\mathrm{past}]/W=\Delta\lambda_x(D_x-1)+O(\Delta^2)
\]
for fixed state and bounded rates. For distinct \(x,x'\) on \(R\), both omitting \(R\), the additional simultaneous proportional loss product per unit time is at most \(\max_y\lambda_y(2+D_xD_{x'})\).

## Why it works

**CHECKED** Since \(P'_n=P_{n-1}\), \(-(\log F_j)'=F_j-F_{j+1}\). The clock restores \(a_KF_jd_j\) per unit time. Hits other than \(x\) cost \((a_KF_j-\lambda_x)d_j\), and selecting \(x\) itself costs \(\lambda_x\) just once. For two points, after excluding the two self-hits, each remaining pair of incident lines meets at most once. Omission removes the shared line. With rates proportional to the full product, summing the omitted products defines \(a_K\) even at saturation.

## Limits

The error constant here is for fixed data. The paper bounds it on stopped paths and separately proves small jump rates. I have not verified every stopping-time or counting estimate.

## Tried on

- Erdős 1159 (2026-12-26) — PROVED ingredient in the logarithmic cap improvement.
- Yang–Mills (2026-12-26) — ARGUED untested. Consider only an auxiliary randomized choice of plaquettes under link-load caps. First test the simultaneous loss after omitting a shared link. If the required object is a measure on group elements, the incidence estimate does not control its density. The geometry is identical for U(1).
