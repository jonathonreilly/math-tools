---
name: Encoding cyclic cosets by ordered-pair colors
does: Represents a union of cosets of a cyclic permutation group without enumerating its powers.
use_when: Local gluing permits several reference identifications followed by one synchronized rotation.
kind: construction
field: Topology and permutation groups
status: proved
checked: Reader checked the congruence compatibility and transport of colorings. No verification of the topological classification.
source: Pair colors on ends https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000180-mapping-class-conjugacy-gi-equivalent/tex/ends.tex#L26-L38 | Relational encoding https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000180-mapping-class-conjugacy-gi-equivalent/tex/punctured.tex#L98-L116
found: 2026-12-22
---

## Statement

PROVED · Let \(\pi\) permute a finite set \(E\) of size \(n\). For each supplied bijection \(\omega:E\to F\) color \((x,y)\in F^2\) by the diagonal \(\langle\pi\rangle\)-orbit of \((\omega^{-1}x,\omega^{-1}y)\) in \(E^2\). Keep distinct colorings as separate objects. Two bijections give the same coloring exactly when they lie in the same right coset \(\omega\langle\pi\rangle\). A relabeling \(F\to F'\) transports the family of colorings exactly when it transports the corresponding union of bijections. With \(k\) representatives this takes at most \(kn^2\) color entries independent of the order of \(\pi\).

## Why it works

CITED · Cyclic groups are 2-closed. CHECKED · A color preserver sends \(x\) to \(\pi^{t_x}x\) by the diagonal pair, and any two exponents agree modulo the gcd of the cycle lengths. For each prime choose the residue from the largest prime power occurring. Pairwise compatibility makes the choice agree at all smaller powers. The Chinese remainder theorem gives one exponent for all points. Transporting a coloring by \(\eta\) replaces \(\omega\) by \(\eta\omega\), proving the family statement. Pair orbits can be computed by traversing the permutation of \(E^2\) once.

## Limits

CHECKED · Use the same reference palette throughout. Permute whole colorings, never the colors within them. On cycles of lengths four and six, separate shifts zero and one pass a single-point orbit test but fail on a cross pair. An arbitrary union must be compared as a family. Matching one coloring alone does not identify the rest.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no analytic use seen. This compresses finite rotational identifications without estimating their weights.
- Graph isomorphism (2026-12-22) · ARGUED, useful for instances with cyclic interface symmetries. The cost may explode with the number of cosets.
