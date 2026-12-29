---
name: Counting separated contacts from missing arm events
does: A multi-arm exponent above the ambient dimension turns one close approach into polynomially many separated contacts.
use_when: One bridge has low probability but lack of a contact across an annulus forces a rare event.
kind: multiscale
field: Near-critical planar FK-Ising percolation
status: proved
checked: CHECKED by Codex by following the final leaf centre and recomputing the entropy and trial exponents
source: https://doi.org/10.5281/zenodo.25655930 §§3–4 Lemma 3.1 and Proposition 4.1 pp. 3–6
found: 2026-12-26
---

## Statement

PROVED using CITED planar estimates. Let B_s(z) be a square of radius s in sup norm on Z². Take the free full-plane random-cluster law with cluster weight 2 and edge parameter p_s at or below criticality, with characteristic length at least 1000N. Use the near-critical length of the paper's reference [2]. Let N=MR for integers M→∞ and R≥R₀ sufficiently large. There exists a>0 such that for each fixed 0<b<1, except with probability o(1) uniformly in R, the following holds simultaneously. Any two distinct open clusters restricted to B_{12N}, each of diameter ≥bN, with points in B_{11N} within R of each other, have at least M^a pairs of points within distance four in B_{11.5N}. Their first points can be chosen mutually ≥100R apart.

Here is a version independent of the characteristic-length convention (CHECKED reduction). It suffices that for the annuli below, a specified k-fold intersection of six-arm events at one centre has probability ≤(2C H^{−2−c})^k, c>0, C fixed, for arbitrarily large fixed H after a fixed mixing buffer D≥1000. The deterministic implication used is that two distinct crossing clusters meeting B_{r/2} and leaving B_{2s} with no contact in between force six arms between r and s.

## Why it works

PROVED. The two primal crossings bound two sectors. In each, dual boundaries of the two cluster membership indicators supply two closed-edge dual crossings. A common dual vertex would put the clusters within contact distance. This gives cyclic types 100100. CITED critical six-arm decay, near-critical stability and relative mixing give the displayed intersection hypothesis.

CHECKED. Set r_i=2000R(DH)^i, s_i=Hr_i, i≥0, s_i≤bN/100. There are n=log_{DH}M+O_b(1) indices. With (1−γ)(2+c)>2 the union cost over the R-net is at most
\[
 C' M^2 2^n(2C H^{-2-c})^{(1-\gamma)n}=o(1)
\]
for H large enough. Starting at the first near point, process scales from large to small. Keep each point and, when possible, a second child at a contact of the same ordered pair between r_i/8 and 4s_i away. For each leaf use its final nearest net point at every scale. Later motion plus rounding is ≤R+4Σ_{j<i}s_j<r_i/50. Thus a nonbranch at scale i forces six arms about that single net point. Every path splits at least γn times. Splitting unit mass equally gives ≥2^{γn} leaves. First separation minus both later motions exceeds 100R. Discard the possible original noncontact and take a<γ log 2/log(DH).

PROVED application. For an independent weak plane of the same kind with length ≥100R and parameter bounded below, add independent vertical edges of probability t. If tR^{7/4}≥M^{−a/8}, adequately populated disjoint annuli around contacts provide bridge trials. With 0<λ<a/14, the source gets conditional success ≥c′M^{−a/4−7λ/2} per trial. The total exponent 3a/4−7λ/2 is positive. The strong plane selects the trials before any weak trial is read.

## Limits

The arm exponent must beat the net dimension for this union bound. The geometry, uniform mass test under exterior conditioning and weak-plane crossing estimates require additional input. I did not rebuild the cited planar theory or the infinite-volume anchor argument. In a different dimension the entropy calculation alone supplies no such geometry.

## Tried on

- Yang–Mills (2026-12-26), CHECKED negative test. Attempt to amplify independent opportunities to switch two Wilson copies by local plaquette flags. The required separating event becomes rare for all raw plaquette partitions satisfying the hypotheses in [the obstruction](plaquette-locking.md). Even adaptive exchanges that retain unordered straight products fail the [sheet test](sheet-affinity.md) in its stated range. Open for gauge-invariant block data that discard these products. Reject a variant if the trial is selected using its own success data without an invariant selection law.
- Unequal-layer crossover outside the bounded window, ARGUED. Test whether a sharper count of contacts with adequate mass gives the conjectured order u²δ^{−5/2}. A contact count without the two-cluster mass lower bound is insufficient.
