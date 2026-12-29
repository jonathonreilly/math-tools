---
name: Simultaneous residue synthesis by shifting one seed
does: Produce arbitrary truncated vectors over a composite modulus from a single vector and scalar controls.
use_when: An encoding allows multiplication and deletion of a constant term but no independent addition of coordinates.
kind: construction
field: Enumerative combinatorics
status: proved
checked: CHECKED by Codex by the determinant and the normalized recursive construction.
source: https://doi.org/10.5281/zenodo.25645597 pp. 2–4, Lemmas 3–4. Size optimization on pp. 22–25.
found: 2026-12-28
---

## Statement

**PROVED** in the stack construction. **CHECKED** abstract form. Fix \(R=\mathbb Z/m\mathbb Z,\ m\ge2,\ b\ge2\). Work with \(b\)-vectors of \(R[[u]]\) to any requested finite precision. Suppose one can start with \(W\), multiply by any common scalar series of constant 1 and apply \(\delta f=(f-f(0))/u\), paying one input degree per shift. If the first \(b\) coefficient vectors of \(W\) form an invertible matrix over \(R\), every vector modulo \(u^{k+1}\), \(k\ge0\), can be made from a single seed using at most \(b\) shifts, with precision through degree \(k+b\) sufficient.

## Why it works

Put \(W_i=\delta^i W\). **CHECKED.** The series matrix with these columns for \(0\le i<b\) is invertible since its determinant is a unit at zero. To realize \(\sum_{i=0}^r A_iW_i\) with \(A_r(0)=1\), recursively build
\[
 W_{r-1}+u\sum_{i<r}(A_i/A_r)W_i .
\]
The new last multiplier again has constant 1. Shift and multiply by \(A_r\). At \(r=0\) multiply directly. To remove the normalization, expand \(W_{b-1}(0)+uQ\) in the basis and shift the result once. Its coordinates at zero are exactly the last standard vector. All additions here plan the coefficients offline.

In the paper, cutting at a forced descent and appending a new maximum multiply weak-cut series, and a fresh maximum alone gives \((1-u)^{-1}\delta\). The word consisting of a 1 then \(b\) twos, normalized by \((1-u)^{b+2}\), gives first row and successive row differences \(2-u,(1-u)^2,\ldots,(1-u)^b\). After one shift the degrees run from 0 to \(b-1\) with leading coefficients \(\pm1\). No division by a nonunit is required.

## Limits

The precise input is access to arbitrary normalized scalar factors. Feasibility of producing them economically and filling unused multiplicities are separate. I did not audit the linear alphabet bound or the classification of integer fibers.

## Tried on

- Yang–Mills (2026-12-28), ARGUED. No evident transfer. Finite modular prescription gives no uniform inequality on real pressures.
- Simultaneous counting problems (2026-12-28), ARGUED. Test a proposed seed modulo every prime dividing the modulus. A rank drop kills this basis construction.
