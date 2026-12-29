---
name: Puncturing a cubic dependence and testing its projected quadrics
does: Build a weighted triorthogonal matrix from projective points and restrict short candidates by their quadratic Hilbert function.
use_when: A cubic identity has one exceptional direction and low-weight spans must miss that direction.
kind: construction
field: Finite geometry and quantum coding
status: proved
checked: Codex checked the rank, tensor and quadratic dimension arguments by hand. Enumeration not replayed.
source: https://doi.org/10.5281/zenodo.25654066 (pp. 1–3, §§1–2 and §3 steps 1, 4–6)
found: 2026-12-26
---

## Statement

PROVED. Over \(\mathbb F_7\), take 16 distinct rational points forming a scheme-theoretic complete intersection of four quadrics in \(\mathbb P^4\). Fix representatives and make one point \(e_0\) by a coordinate change. Use the remaining columns \(a_i\) as \(H=[y;G]\) with first row \(y\). Then \(H\) has rank five and there are nonzero \(c_i,\lambda\) with
\(\sum_i c_i a_i^{\otimes3}=\lambda e_0^{\otimes3}\).
Thus weighted triple products of rows vanish except for \(y,y,y\). The Z distance, minimum number of columns spanning \(e_0\), is at least four iff no triple spans it.

CHECKED converse filter for any field. Given this identity for \(n\) columns with \(G\) of rank \(r\) and all weights nonzero, write \(A,C\) for row spaces of \(G,H\) and \(B^{*2}\) for the span of coordinatewise products of pairs in \(B\). Then
\[
 \dim A^{*2}\le\dim C^{*2}-1\le n-r-1 .
\]
Hence at least \(\binom{r+1}2-(n-r-1)\) independent homogeneous quadrics vanish on the lower columns.

## Why it works

CITED. The complete intersection has Hilbert series \((1+t)^4/(1-t)\), hence cubic evaluation rank 15 and linear rank five. Cayley–Bacharach makes the unique cubic dependence nonzero at every point. CHECKED. Evaluating products of three coordinates gives the tensor identity. A linear form zero on all retained points would also vanish at the puncture by multiplying it by a quadric nonzero there. For the converse, \(c*A\) annihilates \(C^{*2}\) while \(c*y\) annihilates \(A^{*2}\) but pairs with \(y*y\) to \(\lambda\). Quadratic evaluations span \(A^{*2}\).

## Limits

ARGUED. For \(n=14,r=4\) one gets at least one quadric. Two independent ones give a pencil. Collinearities, distance and the full-support cubic condition still require tests. The construction itself is credited to prior work. This argument does not certify the exhaustive lower bound.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. The exact zero patterns concern finite-field evaluation ranks.
