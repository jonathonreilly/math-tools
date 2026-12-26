---
name: Moments from a ratio with forbidden polymers
does: Bound moments of the activity hitting a probe by coefficients of a normalized insertion.
use_when: Connected log coefficients are accessible only at fixed order and a long probe excludes many objects.
kind: concentration
field: Cluster expansions and lattice polygons
status: proved
checked: Codex checked deletion signs, factorials and size conversion. No independent verification of the twist derivative bounds.
source: 237.13 normalized arc entries https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cap-selected-amplitudes-and-triangle-chords-for-honeycomb-walks-September-26-2026/build/sections/projection.tex#L126-L254 · 237.13 fixed twist derivatives https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cap-selected-amplitudes-and-triangle-chords-for-honeycomb-walks-September-26-2026/build/sections/higher-jets.tex#L60-L106
found: 2026-12-22
---

## Statement

**PROVED** Take a finite hard-core gas of objects with nonnegative weights \(w\), incompatibility including repetition, and activity \(\nu w\). Let \(\Xi\) be its partition polynomial. A probe \(\gamma\) forbids a subset of objects of total bare weight \(W(\gamma)\). Write \(\Xi^\gamma\) for the partition after their deletion. For a finite family of probes of nonnegative weights \(a_\gamma\) independent of \(\nu\), set \(A(\nu)=\sum_\gamma a_\gamma\Xi^\gamma(\nu)/\Xi(\nu)\). Then for every integer \(k\ge1\)
\[
 \sum_\gamma a_\gamma W(\gamma)^k\le k!(-1)^k[\nu^k]A(\nu).
\]
For increasing finite exhaustions the conclusion passes at each order if the right coefficient converges and probe weights and forbidden masses increase to their limits.

## Why it works

**CITED** The connected alternating sum at \(r\) positions is zero or of sign \((-1)^{r-1}\) by the hard-core tree identity. **CHECKED** Subtraction of the unrestricted logarithm keeps exactly the negative of connected tuples touching the forbidden set. Substitute \(\nu=-z\) and all terms of the log ratio are nonnegative, starting at \(Wz\). Exponentiation retains \(W^k/k!\) even if the same object appears repeatedly. This argument uses formal coefficients only.

**PROVED** For an arc of depth \(d\) on circumference \(N\), each winding shape of height \(H\) supplies at least \((d-H-C)_+\) hitting placements. With winding mass \(\gtrsim1/N\) and mean height \(O(N)\), Jensen yields \(W\gtrsim(d/N-C')_+\). A row derivative at a point where only a single interval survives bounds the sum of signed coefficients over arc spans by \(C_k N^{-1/4}\). This gives the same order for each fixed excess-depth moment.

## Limits

A radius uniform in \(N\) is unnecessary. Constants may grow too fast to infer an exponential tail. If deletion changes weights of the surviving objects or the probe itself depends on the variable, the coefficient sign argument can fail.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. Look for an insertion that only forbids winding objects in a positive blocked representation. At the first two orders test \(A'(0)\le0\) and \(A''(0)A(0)\ge A'(0)^2\) by the moment bound and Cauchy–Schwarz. A conventional twist that only changes signs is not such a deletion. Without a lower bound on the hit weight of every dangerous sector, moments miss that sector.
