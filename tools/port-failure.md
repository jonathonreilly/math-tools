---
name: Forcing inconclusive patterns by a dark input at one port
does: Lower-bounds the mass of failed three-distinct-port patterns using only column norms of a five-mode unitary.
use_when: Successful patterns give maximally entangled tests and counting all unsuccessful patterns together loses the collision information.
kind: bound
field: Quantum optics
status: proved
checked: Codex checked the dark-input bound, factorial count and completion of the square by hand.
source: https://doi.org/10.5281/zenodo.25647573 §§2, 4, Lemmas 4–5 and 8–9, pp. 3, 6–8.
found: 2026-12-26
---

## Statement

PROVED. Send four equiprobable dual-rail Bell states with one independent ancillary photon through a static \(5\times5\) unitary and count photons exactly. Write \(a_i,b_i,x_i\) for the squared norms of output column \(i\) on the two input rail pairs and the ancillary input. Put \(s_i=a_i+b_i,\ d_i=a_i-b_i,\ q_i=(s_i^2+d_i^2)/4+x_i^2/2-x_i s_i\). Define
\[
 I_j=\tfrac12\sum_{i\ne j}\big[x_i(a_i b_j+b_i a_j)+x_jq_i\big],\quad
 f_j=(s_j+|d_j|)/4-a_j b_j-2x_js_j+\tfrac92 x_j a_j b_j-I_j .
\]
For unambiguous discrimination the probability of an inconclusive pattern with three distinct ports is at least \(\max\{\max_j f_j,\frac13\sum_j(f_j)_+\}\).

## Why it works

CHECKED. Conclusive amplitude matrices are multiples of unitaries, so their probabilities are unchanged if one photon is put in a pure state dark at \(j\) and the other mixed. Either choice gives conclusive mean occupancy at most \(x_j+\min(a_j,b_j)/2\). Subtract from the total \(x_j+s_j/2\). The second factorial moment is \(2x_js_j+a_j b_j\) and triples have probability \(3x_j a_j b_j/2\). Subtracting the duplicated-\(j\) contribution leaves the stated positive triple correction.

PROVED in Lemma 8, \(I_j\) pays for patterns \(iij\) with \(i\ne j\). Column orthogonality leaves a free complex difference \(z\) and sum \(-\tau\) of two projections. The relevant quadratic is bounded by maximizing \(-2x_i|z|^2+2|d_i\tau z|\), giving \(d_i^2|\tau|^2/(2x_i)\). Extend by continuity. Finally each distinct failure is counted at three ports.

## Limits

This bound can vanish. The paper's \(1/2\) optimum needs additional label classification, compensation and computer certificates, which I did not replay. Extra modes invalidate the column normalization used here.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. A boundary perturbation need not preserve the weights of successful configurations.
- Optimal Bell discrimination with additional vacuum modes (2026-12-26) — ARGUED, open. Retain the dark-input test and first rederive the collision subtraction for rectangular frames.
