---
name: Matching all block metrics by local sign corrections
does: Construct four lattices with matching length multisets for every block metric but different global sign classes.
use_when: The observables forget independent signs on blocks and a congruence defect depends on low bits.
kind: construction
field: Inverse spectral geometry
status: proved
checked: CHECKED by Codex by recomputing the discrepancy maps and their ranks over F₂
source: https://doi.org/10.5281/zenodo.25656250 main PDF §§1,4 pp. 1,4
found: 2026-12-26
---

## Statement

PROVED. In Z⁶ use three blocks (x,y),(z,t),(u,v). For c∈{0,2}, d∈{1,3} impose
\[
z\equiv x,\quad t\equiv y\pmod2,\qquad
u\equiv z+t+(c-1)y,\quad v\equiv dy+z-x\pmod4.
\]
The four index-64 lattices have identical multisets of Q₁(x,y)+Q₂(z,t)+Q₃(u,v) for every choice of positive definite binary quadratic forms. No fixed selection of whole-block signs sends one lattice to another.

## Why it works

CHECKED. All three blocks must have the same parity (a,b). Subtract right sides from left sides in the last two equations and divide by two modulo two. Flipping the last and first blocks adds (a,b) and (b,a+b) respectively. Their determinant is a²+ab+b², nonzero for every nonzero bit pair. Each discrepancy is therefore corrected equally often over the sign group. At zero parity the parameters have no effect. Counting signs accounts even for vanishing blocks since each orbit point has the same stabilizer size. Global negation is redundant. A fixed nontrivial relative sign induces a rank-two map on parities, whereas changing parameters adds a nonzero multiple-vector times b, of rank one. Every parity occurs, so no fixed correction works.

## Limits

Special metrics may still give isometric lattices. Equality for all block metrics detects exactly these orbit counts because a generic block metric separates the distinct block outer products in both countable lists. The full classification into eighteen models was not audited.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No direct bound. A model for testing identifiability under sign-blind probes. An observable mixing two blocks may distinguish the examples immediately.
- Inverse spectral problem for flat tori, PROVED in this family. To test a fourth block, compare local sign images and fixed global corrections separately. No higher-block classification claimed.
