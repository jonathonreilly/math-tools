---
name: Closing a good-temperature argument by a common limit
does: Turn sparse ratio estimates into an eventual uniform ratio by identifying the same renormalized limit on every good set.
use_when: Decay is available only where a monotone order parameter changes little over a relative interval.
kind: multiscale
field: Critical phenomena
status: proved
checked: CHECKED by Codex by a two-sided squeeze keeping the window parameter fixed until the limit.
source: https://github.com/david44hello/paper_3d-ising-ordered-phase-mass-gap/blob/b81e481f44bcdc27baa104565f934244045b46ac/paper/3d_ising_ordered_phase_mass_gap_v3.pdf §3 Theorem 3.1 steps 2–4, pp. 9–11 and Appendix B Corollary B.13
found: 2026-12-26
---

## Statement

PROVED (abstracted). Let \(m(t)>0\) be nondecreasing for small \(t>0\), with \(m(2t)\le C m(t)\). Let \(b(t)>0\) be regularly varying at zero of index \(-p\), \(p\ge0\), with ratio convergence uniform on compact subintervals of positive dilation factors. Fix \(A>1\). Define \(G_d=\{t:m(t)\le A m((1-d)t)\}\), \(0<d\le1/2\). Assume \(b(t)m(t)\to M\in(0,\infty)\) on each such set accumulating at zero, with the same \(M\). Then this limit holds unrestrictedly and all sufficiently small \(t\) lie in one fixed \(G_{d_0}\).

## Why it works

CHECKED. Choose \(A^k>C\). For \(0<\epsilon\le1\) one of \(k\) equal subintervals of \([t,(1+\epsilon)t]\) has endpoint growth at most \(A\). Its right endpoint is good for \(d=\epsilon/(2k(1+\epsilon))\). Apply this also to the interval ending at \(t\). Monotonicity and the two good values bound the lower and upper limits by \(M(1+\epsilon)^{-p}\) from below and \(M(1+\epsilon)^p\) from above. Now send \(\epsilon\) down to zero. The unrestricted ratio tends to \((1-d)^{-p}\), strictly below \(A\) for small fixed \(d\).

In §3 the common limit is obtained by adding a field on a remote annulus. The cost to interior moments is \(C_d e^{-c_dK}\) on good temperatures. The field shields the interior from changing the exterior, leaving a reference moment with a limit at each fixed radius \(K\), independent of \(d\). Take that limit first.

## Limits

No uniformity in \(d\) is needed. The common limit and positive normalization are essential. I did not verify the cited shielding theorem. This upgrades a conditional decay result, it does not generate one.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Untested for a monotone Wilson response along the actual coupling family. Reject if the normalized limit depends on the selected subsequence or if good points in continuous coupling miss the allowed meshes. Monotonicity of the difference of torus pressures is not available here.
