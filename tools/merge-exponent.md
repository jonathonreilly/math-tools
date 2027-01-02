---
name: Pairwise merge test for a reporting bottleneck
does: Use finitely many pair merges to rule out all smaller independent reporting channels uniformly in sample size beyond a threshold.
use_when: The null can use memory but each trial must obey a common convex constraint.
kind: bound
field: Statistical decision theory
status: proved
checked: Codex checked the convex-channel reduction, signs of the exponent and change of measure
source: https://arxiv.org/pdf/2612.35536v1 Supplement §S10, Theorem 3, PDF p. 76
found: 2026-12-26
---

## Statement

PROVED (finite alphabet argument). On $m$ symbols let the alternative be iid with positive law $P$ and permit any null whose one-step conditional laws lie in $\mathcal L$, including iid positive $R\in\mathcal L$. Set $f=\log(R/P)$, $d=\max f-\min f$, $B=\inf_{L\in\mathcal L}E_L f$, and $H=\max_{u<v}D(RC_{uv}\|PC_{uv})$ for deterministic channels merging just $u,v$, using natural logs. If $B>H$, for any fixed size $0<\alpha<1$ all sufficiently large $n$ have strictly better optimal power on full data than the supremum with at most $m-1$ symbols per trial, even allowing the channel to depend on $P,n,\alpha$. Apply the same channel independently, with private randomness. Randomized tests are allowed.

## Why it works

CHECKED. Reject for $\sum f\le nB-d\sqrt{n\log(1/\alpha)/2}$. Conditional Hoeffding controls size and $E_P e^f=1$ bounds misses by the exponential of the negative threshold. Any smaller deterministic channel factors through a pair merge. A randomized channel is a mixture of deterministic ones, so joint convexity bounds its divergence by $H$. The report likelihood ratio is an average of the original ratios. Its log has range at most $d$. Under iid $R$, restrict acceptance to report log ratio at most $n(H+\eta)$ and change measure. Misses are at least
\[
 e^{-n(H+\eta)}(1-\alpha-d^2/(4n\eta^2)).
\]
Choose $0<\eta<B-H$.

## Limits

If $R$ minimizes $D(L\|P)$ over a convex null and has full support, the derivative at $R$ gives $B=D(R\|P)$. Distinct ratios then suffice by strictness of the log-sum inequality. Tied ratios can erase the margin. The bound does not cover joint block codes. The source's almost-everywhere assertion was not audited.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. A finite partition of a seam could be tested for lost distinguishability, but repeated seams are not iid under the proposed alternative.
