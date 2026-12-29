---
name: Two resamplings across a translated wall
does: Force a slow observable to agree on nearby macroscopic profiles by comparing coalescence with its conditional squared drift.
use_when: Two rare ensembles can be coupled cheaply on a movable separator, while a global mixing estimate would be circular.
kind: local-to-global
field: Metastability
status: proved
checked: CHECKED by Codex by hand via a finite inequality with both rare-event factors explicit.
source: https://doi.org/10.5281/zenodo.25657634 §3, pp. 6–7, Lemmas 3.1–3.3 and §4 Lemma 4.1
found: 2026-12-26
---

## Statement

PROVED in Lemma 3.3 in the Ising setting. CHECKED finite form extracted from its proof. Let μ be a positive law on a finite product, \(U,W\) complementary coordinate sets and \(K_S\) exact conditional resampling on S. For a real f suppose
\(\mathbb E_\mu\operatorname{Var}(f\mid S^c)\le T_S\mathcal D(f)\) for both sets, with nonnegative \(\mathcal D\). Let events A,B have positive mass, and their f-ranges be separated by at least \(h>0\). Couple draws from \(\mu_A,\mu_B\). Suppose the two conditional laws of U at their W-values have likelihood ratio ≥ \(e^{-C d_W}\) everywhere, for a nonnegative pair cost \(d_W\) and \(C\ge0\). Then
\[
 h^2 e^{-C\mathbb E d_W}
 \le 8(T_U+T_W)\mathcal D(f)(1/\mu(A)+1/\mu(B)).
\]
This also holds on general products with regular conditional laws and measurable maximal couplings.

## Why it works

CHECKED. Maximal U coupling succeeds with probability ≥ the overlap lower bound. Given success, use the same W draw. Jensen gives the displayed exponential. On success the sum of the two squared changes is ≥ \(h^2/2\). Under stationarity each step costs twice the mean conditional variance. Squaring the two-step change costs another factor two. Conditioning just the starting point costs **one** reciprocal mass per path.

PROVED application. On the periodic three-dimensional nearest-neighbor Ising cube with fixed β, field of order \(1/L\), site heat baths of rate one, use p planes per coordinate, one site thick. A random translation puts any mismatch on W with probability ≤ \(3p/L\). Each mismatch costs at most \(24\beta\) with normalization. Scanning walls and boxes separately costs cutwidth \(O_p(L)\) and \(O(L^2/p^2)+O_p(L)\). For \(\mathcal D\le e^{-(K+\delta)L^2}\), event masses ≥ \(e^{-(K+o(1))L^2}\), choose p large, then require sufficiently small mean mismatch fraction. Distinct fixed mark values become impossible.

## Limits

The application needs a coupling at the microscopic level, not just nearby magnetizations. CITED inputs to the paper’s profile argument include the phase large deviations. I did not verify that passage, the exit law or the sharp barrier. Large \(T_S\) or a wall cost on the same scale as the entire drift exponent can destroy the conclusion.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, open as a diagnostic. For two conditionally sampled slab interiors optimize a translated separator over gauged couplings and measure log overlap, then test whether the two conditional variance costs fit the inequality. Bare disagreement of continuous links is almost surely total under independent draws. A loss of order β times a microscopic wall area with no compensating exponent kills this version. Heat-bath time also needs a bridge to physical transfer time.
