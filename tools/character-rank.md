---
name: Rank uncertainty for character-weighted maps
does: Lower-bound the sum of ranks of Fourier combinations using noncommutative rank.
use_when: Scalar uncertainty loses the dimension of each coefficient image.
kind: algebraic
field: Finite harmonic analysis
status: proved
checked: CHECKED by Codex on the full-source case and sharp cyclic example
source: https://hexagonmath.org/2612.09566v1 pp. 2 and 9–11, Theorem 1.1, Proposition 5.2 and Lemma 5.3
found: 2026-12-28
---

## Statement

**PROVED.** Let \(G\) be finite, \(M_i:X\to Y\) a finite family over any field \(K\) with both spaces finite-dimensional, \(\chi_i:G\to K^\times\) distinct homomorphisms. Set \(\nu=\min_{U\le X}(\dim X-\dim U+\dim\sum_i M_iU)\). Then
\[
 \left(\sum_i\operatorname{rank} M_i\right)\sum_{g\in G}\operatorname{rank}\left(\sum_i\chi_i(g)M_i\right)\ge |G|\nu^2 .
\]

## Why it works

**CHECKED.** Work in \(\bigoplus_i\operatorname{im}M_i\), of dimension the first factor. Move the image \(A\) of \(x\mapsto(M_ix)_i\) by the diagonal characters. The rank lost is intersection with the kernel \(H\) of addition. Distinct characters separate blocks, so invariant spaces split by blocks (isolate a block by multiplying differences of diagonal operators and scalars). If \(\nu=\dim X\), the column map is injective. For invariant \(P\), the preimage of \(P\) has dimension at most that of its summed image under the family, which lies in the addition image of \(P\). Thus apply the orbit slope bound with zero slack.

**PROVED.** Full target follows by duality, or exchange \(A,H\) with slack \(\dim A-\nu\). Split a general family at a minimizing \(U\) into full target on \(U\) and full source on the quotient. Both rank sums dominate the sums on the two pieces. Combine by Cauchy.

## Limits

Equal identity coefficients for all characters of a cyclic group over the complex numbers give equality since only the identity frequency survives. Repeating characters can cancel identically. I did not audit all extensions to other weights.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct use. Center Fourier projections can have high rank with arbitrarily small trace weight. Nonabelian irreducible characters are not the scalar homomorphisms required here.
