---
name: Screening cyclic covers for positive first Betti number
does: Filter many candidate covers with one character table before demanding exact rational rank witnesses.
use_when: A finitely presented group has finite abelianization but has many small cyclic quotients.
kind: computation-to-proof
field: Combinatorial group theory
status: proved
checked: I checked the direction of rank specialization and the multiplicity factor. No GAP or data files were run.
source: https://arxiv.org/pdf/2612.35858v1 §7, pp. 10–12, Theorems 7.1 and 7.3
found: 2026-12-26
---

## Statement

**PROVED** using **CITED** Shapiro and character decomposition. Let \(H=\langle x_1,\dots,x_m\mid R\rangle\) be finitely presented with \(b_1(H;\mathbb Q)=0\). Let \(\chi:H\twoheadrightarrow\mathbb Z/q\), \(q\) prime. Form the relator-by-generator Fox matrix \(M\) evaluated at a primitive \(q\)-th root raised to the character values. Then
\[
 b_1(\ker\chi;\mathbb Q)=(q-1)(m-1-\mathrm{rank}_{\mathbb Q(\zeta_q)}M).
\]
Replacing the rank by the rank after reduction to a primitive root in \(\mathbb F_\ell\), prime \(\ell\equiv1\bmod q\), gives an upper bound. A zero discards the candidate. Positive exact \(b_1\) proves infinitude of every containing group.

## Why it works

**CHECKED.** Tabulate the prefix of every relator in the maximal elementary abelian \(q\)-quotient. For a positive occurrence add its prefix before the letter to that generator's histogram. For an inverse subtract the prefix after the letter. Fourier evaluation gives the twisted relations for all characters. A nontrivial character has one dimension of coboundaries. The trivial contributor vanishes and the other \(q-1\) ranks agree by Galois conjugacy. A nonzero reduced minor came from a nonzero original minor, proving the direction of the screen.

## Limits

**PROVED · procedure.** Rebuild a survivor with a Schreier presentation, delete a spanning tree, abelianize and certify the rank over the rationals. Reduction can create spurious nullity. The paper's computed examples have not been kernel-replayed here. Zero first Betti number never certifies finiteness.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. A homology rank does not control a positive transfer spectrum.
- **ARGUED · Mennicke's infinitude problem (2026-12-26).** Worked for some groups in the paper. Its §7 search reports no positive witness for 37, 149 or 173 in the covers tried. A zero modular upper bound rules out just that cover.
