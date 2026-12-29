---
name: Hidden Hall deficits at a degree hitting time
does: Independent directed edge clocks give a geometric number of hidden missing columns when the last empty row fills.
use_when: Edges can enter a closed block but cannot leave it and overall degrees look adequate.
kind: counterexample
field: Random directed graphs
status: proved
checked: CHECKED by Codex using joint star survival probabilities and deterministic time bracketing
source: https://doi.org/10.5281/zenodo.25656689 Theorem 1(2c), Appendix A.4, pp. 28–29
found: 2026-12-26
---

## Statement

PROVED (obstruction part). Take n independent fair labels A or B. Each ordered pair of distinct vertices has an independent exponential first-arrival clock conditional on the labels, of rate W/n with rows and columns A,B and W = ((4c,2c),(0,c)), 0 < c ≤ 1/4. At the first time T all in- and out-degrees are positive, let Z count B vertices with no predecessor in B. Then for fixed integer j ≥ 0,
\[
\Pr(Z=j)\longrightarrow 2^{-j-1}.
\]
On Z ≥ k the matching between a left and a right copy of the vertices using directed edges has deficiency at least k. Thus with limiting probability at least 1/4 it cannot support even a matching of size n−1.

## Why it works

CHECKED. Condition on m = |B| with m/n → 1/2. At time t(z) = n(log m + z)/(c(m−1)), only the B out-stars can still prevent T, with probability tending to one for each bounded z. Indeed every other total degree has a rate approaching at least 3c/2, so a union bound works. For r specified internal out-stars and s specified internal in-stars the probability of remaining empty at t(x) and t(y), respectively, is
\[
m^{-r-s}e^{-rx-sy}\exp(O(rs\log m/m)).
\]
Only the at most rs shared clocks were counted twice. Joint factorial moments therefore give independent Poisson limits at fixed thresholds. In particular the last out-star time in z units has Gumbel limit G, independent in the limit of the empty-column count at any fixed y. Bracket G on a finite mesh in a large compact interval, bound the decreasing count by its two endpoint counts on each bin, shrink the mesh and send the tails away. This gives Poisson mean exp(−G) at the stop. Mixing over that unit exponential mean gives the displayed law. B rows have at most m−Z possible columns, regardless of incoming edges from A.

## Limits

The full equality for controllability also uses homogeneous matching and source reachability. I did not audit that converse or the general graphon characterization. Pairwise covariance alone would not justify random-time substitution. Positive reverse rates may remove the Hall witness.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No direct use seen. The clock independence and a genuinely closed sector are missing for a Gibbs field. A warning against using marginal occupancies to infer coverage of all transfer modes.
