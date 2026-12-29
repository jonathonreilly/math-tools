---
name: Exact singularity margin for paired contrasts
does: Turn a nonlinear determinant witness into an exact coordinatewise perturbation margin with a matching adversary.
use_when: Each contrast uses its own two readings, and the null model forces a square contrast matrix to be singular.
kind: bound
field: Quantum information
status: proved
checked: CHECKED by Codex by hand for both norm directions, an admissibility condition and a mixture counterexample. No hardware or Lean replay.
source: https://doi.org/10.5281/zenodo.25656953 §§1 and 3, pp. 1–3, eq. (4)
found: 2026-12-26
---

## Statement

CITED Rohn formula used by the paper at dimension three. CHECKED. Let D be invertible real \(n\times n\), \(D_{ij}=p^+_{ij}-p^-_{ij}\), all readings separately variable. Put \(M=\max_{y,z\in\{-1,1\}^n} z^T D^{-1}y\). With unrestricted real errors the least maximum absolute change in any **reading** making D singular is \(1/(2M)\). For probabilities in [0,1] this is a lower bound, exact if the exhibited changes stay in the cube. For classical prepare-and-measure data with n pairs and n binary settings, a fixed encoding into at most n messages and a fixed decoder (independent local randomization allowed) force singularity.

## Why it works

CHECKED. Each row contrast of encoding distributions has zero sum, so the contrast matrix factors through dimension at most n−1. If \((D+E)x=0\), normalize \(\|x\|_1=1\). Since M is the infinity-to-one norm of \(D^{-1}\) by convexity, \(1\le M\|Ex\|_\infty\le M\max|E_{ij}|\). Conversely use maximizing signs and \(E=-yz^T/M\). This annihilates \(D^{-1}y\) after addition to D. Split E equally with opposite signs between each pair. A null model smaller than the singular set may be farther away.

## Limits

A shared random choice between encoder and decoder changes the null. CHECKED example for n=3. Choose a uniform sign triple s. For input pair j transmit the one-bit sign (s_j) on plus and its opposite on minus. On setting k output the event that the received sign equals (s_k). The contrast is (ss^T) before averaging and I afterwards. A linear score bounded on every strategy survives mixing. The paper uses rational convex weights and separating normals for that different question. Stationarity, input isolation, finite-shot error and data selection are outside this algebra.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. A probe matrix built by averaging gauge backgrounds is a mixture. Check if its singularity hypothesis survives even two sectors before using this as a rank test.
