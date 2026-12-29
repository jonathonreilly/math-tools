---
name: Paying for adaptive radius guesses with disjoint client balls
does: Guess up to m hidden distances within controlled error with probability exponential only in m at fixed accuracy.
use_when: Individual scales range widely but past guesses persist as reference points and there is a global cost budget.
kind: multiscale
field: Metric optimization
status: proved
checked: CHECKED by Codex — recomputed disjointness, index cap, and likelihood under adaptive stopping. Full proxy recovery was not verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Single-Exponential-Recovery-and-Bounded-Price-Strictness-for-Metric-k-Median-September-24-2026/paper.pdf §4, computable radius, amortized guesses and adaptive trajectories
found: 2026-12-26
---

## Statement

**PROVED.** In a metric with nonempty finite client set \(D\) and fixed nonempty finite comparison set \(O\), suppose \(P=\sum_{w\in D}d(w,O)>0\) is known or correctly guessed. Fix \(m\ge1\) integral and \(0<\kappa\le1\). At up to \(m\) adaptive client choices \(w\), let \(r=d(w,O)\) be hidden. For sorted client distances \(d_j\) from \(w\) put \(q=\min_j\max(d_j,P/(mj))\). Maintain all earlier leaves attached at \(w_a\) with lengths \(R_a\), and let \(D_\Lambda=\min_a(d(w,w_a)+R_a)\), infinity when empty. There is a blind procedure attaining
\[
 r\le R\le(1+\kappa)r+\kappa q
\]
at every chosen client with probability at least \(c_\kappa^m2^{-(10/(9\kappa)+1)m}\).

Choose uniformly between the following menus. Let \(M=1+\lceil10/\kappa\rceil,\ E=\min\{e\ge0\text{ integral}:(1+\kappa)^e\ge10\},\ J=1+\lceil2m/\kappa\rceil\), and \(c_\kappa=1/(3\max(M,E+1))\).

1. \(j\kappa q\), uniform \(1\le j\le M\).
2. \(D_\Lambda/(1+\kappa)^e\), uniform \(0\le e\le E\), abort if empty.
3. \(j\kappa q\), probabilities proportional to \(2^{-j}\) for \(1\le j\le J\).

## Why it works

**CHECKED.** Prescribe menu one for \(r\le10q\), rounding up with minimum index one. Otherwise use menu two if \(D_\Lambda\le10r\), taking the last entry still above or equal to \(r\). Earlier correct guesses ensure \(D_\Lambda\ge r\). In the remaining case use menu three and round up.

Two menu-three closed client balls of radii \(q_a,q_b\) cannot meet. Otherwise \(d(w_a,w_b)<(r_a+r_b)/10\) gives \(r_a/r_b<11/9\) by Lipschitzness. The older leaf then gives \(D_\Lambda<3r_b\), contradicting the later choice. Each disjoint ball contains at least \(P/(mq)\) clients paying more than \(0.9r\) each. Thus \(\sum r/q\le10m/9\) over these guesses and \(\sum j\le(10/(9\kappa)+1)m\). The individual bound also fits \(J\).

For an adaptive guide that conditions at each of at most \(2m\) steps on an eligible mode and client event of probability at least \(\rho\), with the same updates and at most \(m\) prescribed additions, multiply the guarantee by \(\rho^{2m}\). Sum over all terminal guided histories, which are prefix-free. Save every prefix when the stopping predicate is hidden.

## Limits

Discarding old leaves invalidates the separation. The weight \(P\) must come from the same comparator at every step. No polynomial success claim for arbitrary \(m\) follows.

## Tried on

- **ARGUED — SU(2) Wilson theory (2026-12-26), no direct use.** One could sample sparse exceptional block scales. First count necessary additions as the mesh shrinks. Spending a fixed factor per scale over unboundedly many scales already loses uniformity without a separate gain.
- **ARGUED — Parameterized clustering (2026-12-26), worked in the source.** At most logarithmically many missing centers make repetition polynomial. The same scheme for other clustering losses needs a population inequality matched to that loss.
