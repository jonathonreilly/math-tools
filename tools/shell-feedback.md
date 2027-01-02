---
name: Absorbing the feedback from a wired patch
does: Upgrades a patch-to-site odds estimate to a patch-to-patch estimate with no factor for the number of sites in the receiving patch.
use_when: Wiring a target changes the correlations used to estimate its own influence.
kind: decay-and-gaps
field: Ising and random-cluster models
status: proved
checked: Codex checked both feedback denominators and the two-mark probability table. Separator and field inequalities are cited.
source: https://doi.org/10.5281/zenodo.25646325 §3, pp. 4–6, (3.2)–(3.7)
found: 2026-12-27
---

## Statement

**PROVED** In a finite zero-field ferromagnetic Ising model let distinct disjoint patches be wired internally to separate free spins \(A,B\). Take a separating shell \(S\). For nonnegative, nonzero weights let \(U=\sum_{z\in S}w_z\sigma_z\), \(P(X)=\sup_w\langle XU\rangle/\|U\|_2\) in the wired law. Suppose \(\|U\|_2\ge s\sum w_z\), \(s>0\), \(\max_z\langle B\sigma_z\rangle\le bs\), and in the model with the \(B\) wiring removed \(\max_z\langle A\sigma_z\rangle\le as\). Take \(a,b\ge0,\ 2b^2<1\). Using the **CITED** separator inequality \(\rho=\langle AB\rangle\le2P(A)P(B)\) and GHS, one gets
\[
\rho\le 2ab/(1-2b^2).
\]
The log cross ratio of the four constant assignments on the two patches in the original model is \(4\operatorname{arctanh}\rho\).

## Why it works

**CHECKED** Pin \(B=+\). The even product \(A\sigma_z\) has unchanged expectation. Its conditional covariance is bounded by the correlation before wiring \(B\), since the pin adds positive fields or is a limit of such fields. Its product of means is \(\rho\langle B\sigma_z\rangle\). Thus \(P(A)\le a+\rho P(B)\) and \(P(B)\le b\). Substitute and absorb. By spin flip the four assignment probabilities, after normalizing their sum, are \((1\pm\rho)/4\) per entry.

**PROVED** The first pass takes a small wired patch versus one far site, with the shell around the patch. The second uses the far-site estimate on the new shell and bounds the local response by merging the marks and using subadditivity of the induced magnetizations. This makes \(b\) small before division. Summing over patches then pays for patches rather than individual vertices.

## Limits

**CITED** The projection inequality for positive shell weights is essential. I did not rederive that input or the near-critical comparison. Identifying the two marks would force a connection artificially. External-field ghost connections must be excluded from the crossing event.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), no direct use seen. A positive cone of shell observables and covariance domination after pinning are missing. Test the proposed cone under a single holonomy tilt first. The one-plaquette ordering reversal in [the pin test](../work/2026-12-26/b28/Pin.md) cautions against assuming a ferromagnetic order.
