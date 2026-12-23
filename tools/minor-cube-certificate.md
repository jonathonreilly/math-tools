---
name: Boolean certificates with bounded degree along low-rank lines
does: Represents a Boolean identity between products of two principal minors by multipliers of at most three minors each.
use_when: Total degree is expensive but tests can be restricted to low-rank matrix increments.
kind: algebraic
field: Algebraic complexity
status: proved
checked: Reader checked the repeated-index case, the telescoping and the degree along arbitrary rank-limited lines. The construction of the direction set was not replayed.
source: Minor extension https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000184-pcp-by-determinants/tex/minors.tex#L32-L61 | Vanishing certificate https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000184-pcp-by-determinants/tex/minors.tex#L62-L91
found: 2026-12-22
---

## Statement

PROVED · Let \(W\) be a linear matrix space over a field containing every diagonal \(n\times n\) matrix, and let \(D_I\) be its principal minors including \(D_\varnothing=1\). Use generators \(Z\) consisting of \(M_{ii}^2-M_{ii}\) and a basis of the span on \(W\) of the off-diagonal entries. If a linear combination \(\Phi\) of \(D_I D_J\) vanishes on all Boolean diagonal matrices, then
\[
\Phi=\sum_z zG_z
\]
with each multiplier a linear combination of products of at most three arbitrary minors. Along \(M+tH\) for \(\operatorname{rank}H\le b\) each multiplier has degree at most \(3b\). The note uses three blocks of rank-one moves, giving nine. CHECKED · The proof below uses no further restriction on \(W\) or the field.

## Why it works

CHECKED · Write \(J_a\) for sums with at most \(a\) minors per multiplier. For \(i\in I\), row expansion gives \(R=D_I-M_{ii}D_{I-i}\in J_1\). For every \(I\),
\(M_{ii}D_I-D_{I+i}\in J_2\). When \(i\notin I\) expand the larger minor. Otherwise use \((M_{ii}-1)R+(M_{ii}^2-M_{ii})D_{I-i}\).
Transfer one index \(i\) of \(J\) into \(I\) by
\[
D_ID_J-D_{I+i}D_{J-i}=D_I(D_J-M_{ii}D_{J-i})+D_{J-i}(M_{ii}D_I-D_{I+i}).
\]
Each difference belongs to \(J_3\). Add the differences, so the cost never accumulates. The remaining single minors restrict to a basis of multilinear monomials on the cube and their coefficients vanish. A minor sees degree at most \(b\) since more than \(b\) columns from \(H\) are dependent.

## Limits

CHECKED · This controls directional degree, neither total degree nor the number of summands. Restricting the available Boolean diagonals spoils the last independence argument. Nonprincipal minors are needed in the multipliers.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no direct use. Center signs may be Boolean but the Wilson action depends on the other degrees of freedom as well. A polynomial certificate on the diagonal cube misses them.
