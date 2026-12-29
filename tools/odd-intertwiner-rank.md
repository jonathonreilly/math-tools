---
name: One maximal minor for an unpaired symmetry line
does: Identify an exceptional eigenspace and its character for a whole commuting family without diagonalizing it.
use_when: An involution splits a space into dimensions differing by one and available operators reverse the grading.
kind: algebraic
field: Arithmetic of lattice flags
status: proved
checked: CHECKED the rank ceiling, the image and the trace identity by hand.
source: https://doi.org/10.5281/zenodo.25651310 pp. 3–4, §§2.4–4, Theorem A and Proposition 4.1
found: 2026-12-26
---

## Statement

PROVED mechanism. Let a rational vector space with positive definite real inner product have an isometric involution \(J\) with eigenspace dimensions \(m+1,m\) in signs \(+,-\). Suppose \(D\) is rational, self-adjoint and \(DJ=-JD\). If an integral matrix for \(D\) after clearing denominators has a \(2m\) minor nonzero modulo a prime, then \(L=\ker D\) is a rational line in the plus space. Every \(T\) commuting with \(D,J\) acts on \(L\) by \(\mathrm{tr}(JT)\). Every \(A\) commuting with \(D\) and anticommuting with \(J\) kills \(L\).

## Why it works

CHECKED. Each off-diagonal block has rank at most \(m\). The minor forces both ranks to equal \(m\). The negative space maps isomorphically onto the orthogonal complement of \(L\) in the positive space. Paired traces cancel, and \(AL\) lies in the zero negative kernel. For several candidates try a small integer linear combination. In a graph quotient by vertex differences, subtract a potential making the edge values on a spanning tree zero. The remaining oriented edges supply integral quotient coordinates.

## Limits

A failed minor gives no upper bound. Verify action on the quotient and exact commutation there. In the paper the split is 39 versus 38 and the reported minor is 6 modulo 13. Those matrix entries and the automorphic identification were not verified here.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, untested as a diagnostic. Try pairing two finite symmetry sectors of a transfer truncation and examine the unmatched trace. A growing imbalance, broken commutation under truncation or lack of control of the paired positive trace kills its use for the full defect. A signed trace alone is insufficient.
