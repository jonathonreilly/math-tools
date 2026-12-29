---
name: Residue obstruction to a fixed vector of elliptic monodromy
does: Exclude a common invariant direction by pairing a twisted meromorphic kernel with a fixed covector.
use_when: A doubly periodic singularity is transported by two linear symmetries and its residue has large image.
kind: rigidity
field: Classical Yang–Baxter equations
status: proved
checked: Codex proved the explicit residue criterion and tested the adjoint twists. The classification and extraction of monodromy are imported.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/belavin-drinfeld-cybe.html §§3, 5–6, BE 2.39 invoking BE 2.38 and 2.36–37
found: 2026-12-28
---

## Statement

**CITED** in BE 2.39. In the nondegenerate complex simple difference-form classical Yang–Baxter problem, a full rank-two lattice of poles gives two commuting automorphisms without a common nonzero fixed vector. The classification then restricts the Lie algebra to type A.

**CHECKED** sufficient version of the analytic obstruction. Let \(V,W\) be finite dimensional complex vector spaces, \(A_i\in GL(V)\), and \(R:\mathbb C\to V\otimes W\) meromorphic with poles only in \(\Lambda=\mathbb Z\omega_1+\mathbb Z\omega_2\), with real-linearly independent generators. Suppose \(R(z+\omega_i)=(A_i\otimes1)R(z)\) and the residue at zero maps \(W^*\) onto \(V\). Then \(A_1,A_2\) commute and their dual actions have no common fixed covector except zero. If they preserve a nondegenerate bilinear form on \(V\), there is no common nonzero fixed vector either.

## Why it works

**CHECKED.** Compare the two orders of translation, take the residue and use surjectivity. If \(\ell A_i=\ell\), the scalar \((\ell\otimes w)R\) for \(w\in W^*\) is periodic in both directions. On a translated fundamental cell containing zero in its interior, opposite sides cancel. The only residue is therefore zero for every \(w\). Thus \(\ell\) kills the image. An invariant form identifies vectors with covectors. On a simple Lie algebra use the Killing form.

## Limits

A full-rank leading coefficient at a double pole does not suffice. The scalar Weierstrass function has zero residue and trivial twists. Several poles per cell allow residue cancellation. The two shifts alone do not imply the pole hypothesis. I did not derive the residue and shift hypotheses from the nonlinear equation.

## Tried on

- **CHECKED — Yang–Mills (2026-12-28), failed for an untwisted flat background.** Commuting SU(2) holonomies share a Cartan axis. In contrast the lifts \(i\sigma_x,i\sigma_z\) anticommute and their adjoints are commuting half-turns with distinct axes. They remove constant adjoint directions in a twisted box, but this gives no comparison to the required untwisted trace or bound on near-zero modes.
