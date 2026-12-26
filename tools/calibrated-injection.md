---
name: Calibration of sparse random injections
does: Preserve prescribed row laws exactly while controlling every small joint atom by its independent probability.
use_when: Rare prescribed values matter multiplicatively and columns have substantial spare capacity.
kind: construction
field: Probabilistic combinatorics
status: proved
checked: CHECKED by Codex for the price separation, forced likelihood and error scales.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-hypercube-Ramsey-number-has-linear-order-September-23-2026/paper.pdf §3, near-product injections, steps 1–4
found: 2026-12-26
---

## Statement

**PROVED.** Each of finitely many rows \(i\) has a law \(\widehat p_i\) on a finite output space with a shared label coordinate in \([d]\) of marginal \(p_i\). Assume \(p_i(y)\le d^{-0.95}\) and \(\sum_i p_i(y)\le0.4\) for all \(i,y\). For sufficiently large \(d\) there is a joint law with distinct labels almost surely, the exact row marginals, and for all \(J\) of size \(\ell\le d^{0.025}\),
\[
 \Pr(\forall i\in J,\ O_i=o_i)\le e^{\ell d^{-0.04}}\prod_{i\in J}\widehat p_i(o_i).
\]
Conditionally sample the side data independently after assigning labels.

## Why it works

Allow columns up to \(1/2\) and atoms \(O(d^{-0.95})\). Complete \(m\) rows to \(t=\lceil2d/3\rceil\) using dummy probabilities \((t/d-\sum_i p_i(y))/(t-m)\). A random ordering has a realization where all prefix column masses before \(j\) are \(s_j=(j-1)/d+O(d^{-1/8})\). Sample in that order conditional on availability. Bounded increments and summation by parts on these prefixes bound the running maximum error \(e_b\) of used mass versus \((j-1)/d\) in every row by \(O(d^{-1/8}+d^{-1}\sum_{j<b}e_j)\) up to the first error above \(1/20\). This gives tracking within \(d^{-0.1}\) except with exponentially small probability in a power of \(d\).

Reserve all future target labels and force them at the queried steps. Relative to this law each forced step costs \(p_i(y_i)\) divided by available mass. Ordinary steps contribute the probability of missing pending labels given availability. For one target the linear hazard summed to its turn is \(-\log(1-(i-1)/d)+O(d^{-0.1})\), cancelling the availability denominator in log scale. Cross errors cost \(O(\ell^2d^{-0.95})\). One forced target still tracks, so the singleton comparison is two-sided with relative error \(O(d^{-0.09})\).

**CHECKED.** For arbitrary row prices subtract each row mean, giving \(b_i\). Tilt by \(1+\delta\operatorname{sgn} b_i,\ \delta=d^{-0.05}\), and normalize. Expected price rises by at least \(\delta E|b_i|/(1+\delta)\), dominating the two-sided singleton error. Joint loss adds at most \(\ell\log((1+\delta)/(1-\delta))\), within the stated slack. Thus every price direction is attained or exceeded in the same compact convex set of admissible joint laws. Separation gives the desired exact marginals.

## Limits

No lower product bound for multiple queries, no promise for saturated columns. This constructs a law on injections, unlike comparison of a given uniform injection to maps with repeated labels. I did not verify every martingale tail or the cube parameter regimes.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26), no current use.** Seam permutations saturate columns. An auxiliary dilute allocation may fit, but exact single-site marginals do not preserve Wilson plaquette weights.
