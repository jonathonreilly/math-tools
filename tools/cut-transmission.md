---
name: Disagreement mass on a separating cut
does: A lower bound on disagreement mass per hit turns one cut statistic into control of every bounded target test.
use_when: A Markov separator has many sites but one disagreement typically brings a cluster.
kind: comparison
field: Critical planar Ising models
status: proved
checked: CHECKED by Codex — coupling by cluster recolouring, loss from overlaps and extension to signed sources. The planar cluster estimates are not rederived.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Buffered-comparison-and-stopping-band-resolution-in-critical-Ising-September-23-2026/build/sections/transmission.tex#L72-L175 §4, transmission and signed sources | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Buffered-comparison-and-stopping-band-resolution-in-critical-Ising-September-23-2026/build/sections/transmission.tex#L581-L687 §4, summation | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Buffered-comparison-and-stopping-band-resolution-in-critical-Ising-September-23-2026/build/sections/descriptors.tex#L10-L137 §§8–9, application to stopped laws
found: 2026-12-22
---

## Statement

**PROVED, in the following conditional form.** Take two laws on signs, ordered on a separator \(J\) in a common coupling \(\eta\ge\xi\). The target has the same conditional kernel given \(J\) in both laws. Partition \(J\) into patches \(b_i\), with counting sets \(L_i\subset J\) of multiplicity at most \(K\). Put \(D=\{x:\eta_x\ne\xi_x\}\). Suppose
\[
 E|D\cap L_i|\ge m\,P(D\cap b_i\ne\varnothing),\qquad m>0,
\]
and changing only \(b_i\) changes the conditional expectation of every target test \(h\) by at most \(\omega\|h\|_\infty\), uniformly in the other cut spins. Then with \(\Delta\) denoting upper minus lower expectations,
\[
 |\Delta h|\le {K\omega\over 2m}\|h\|_\infty\Delta\sum_{J}\sigma_x .
\]
The same inequality holds with \(\Delta h=E[q h]\) and the corresponding right side if \(q\) is a centered density on a finite source cube pairing nonnegatively with every increasing function, and the hypotheses hold uniformly for each ordered source pair with its Gibbs continuation.

## Why it works

**CHECKED.** Telescope the common kernel one patch at a time. Pay only on a hit. The sum of hit probabilities is at most \(K E|D|/m\), and \(2E|D|=\Delta\sum_J\sigma\). For signed data the normalized positive and negative parts admit ordered transport since a lower set of demands \(B\) has mass at most the upper supply on its upward closure. Multiply back by their common mass.

**PROVED.** In the zero-field pair ferromagnet start with independent replicas with ordered pins. Across the boundary of their disagreement set the two energies cancel. Inside, the coupling doubles. Give each open random-cluster component missing the disagreement pins the same fair sign in both replicas. This preserves each marginal and leaves precisely the pin-connected components different. In the paper's clear planar patches of width \(w\) at separation \(s\), a surrounding circuit and connected segment give \(m\gtrsim w^{7/8}\), while the buffered oscillation is \(O((w/s)^\delta)\), \(0<\delta<1/8\). Thus the cost for \(s^{-7/8}\sum_J\sigma\) is \(O((w/s)^{-7/8+\delta})\).

## Limits

**PROVED.** The mass estimate uses the original coupling, before freezing the other patches for the telescope. A changed distant wall can change the lookup law. In §§8–9 the authors close slit ends with small pinned neighborhoods and approximate each good stopped transcript by one of finitely many signed contours. With TV error \(\eta\), bad probability \(\epsilon\) and band density ratio at most \(B\), the squared lookup error for tests bounded by \(H\) is at most \(4H^2(\eta^2+B\epsilon)\) for the same continuation.

## Tried on

- **ARGUED · SU(2) (2026-12-22), open only with a replacement for order.** Test a proposed cut charge on two holonomy sectors with identical charge but different transmitted loop laws. One such pair rules out the bound for that charge. The signed Wilson plaquette already prevents a direct arbitrary-pin application of ferromagnetic comparison.
