---
name: Synchronized descent with three transforms of a triple
does: Converts a subtraction rule with an uncontrolled stopping time into a uniform bound on a cubic invariant.
use_when: Individual Euclidean descents can stop with two large coordinates and one small coordinate.
kind: multiscale
field: Combinatorics on words
status: proved
checked: Reader checked the interleaved recurrence, endpoint cases, determinant and finite difference. No replay of the full word-equation reduction.
source: Admissibility and subtraction https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000192-word-equations-length-undecidable/tex/borders.tex#L3-L47 | Descent and invariant https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000192-word-equations-length-undecidable/tex/cubic.tex#L1-L69 | Three consecutive translates https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000192-word-equations-length-undecidable/tex/squares.tex#L15-L39
found: 2026-12-22
---

## Statement

PROVED · Use any permutation-invariant class of integer triples with entries at least \(m\ge1\) such that for \((x,y,z)\) in the class with \(x\) largest, \(x-y-z>-m\), and if \(x-y-z\ge m\), then \(S(x,y,z)=(y,z,x-y-z)\) is in the class. If \(P,(I+S^2)P,(S+S^2)P\) all belong, then some \(k\ge0\) satisfies \(\|S^kP\|_\infty<15m\). Hence
\[
|N(P)|<50000m^3,\qquad N(P)=\det(S^2P,SP,P).
\]
In the note the class arises by requiring three different letters just beyond specified overlapping word borders.

## Why it works

CHECKED · Interleave the three trajectories, starting with \(P\) and its two images, and write \(c_j\) for successive first coordinates, starting at zero. Each triple is \((c_j,c_{j+3},c_{j+6})\). In a group of nine starting at \(3k\) the entries are
\[
x,\ x+z,\ y+z,\ y,\ x-z,\ x-y,\ z,\ 2y+z-x,\ y-z
\]
for \((x,y,z)=S^kP\). Thus \(c_j-c_{j+3}\) is one or two times \(c_{j+5}\), and \(c_j-c_{j+6}\) one or two times \(c_{j+4}\).

Take the first \(h\) with \(c_h<m\). It exists by strict integer descent if all remain positive, and \(h\ge9\). All triples starting through \(h-7\) remain in the class and have largest first entry. Applying the lower subtraction bound to the last three gives \(c_h,c_{h+1},c_{h+2}>-m\). If \(c_{h+1}\ge m\), the triple starting at \(h-5\) is in the class. Its first two entries differ by less than \(2m\), and the first exceeds the third. So the third is below \(3m\). If \(c_{h+2}\ge m\), take the triple starting at \(h-4\). The first differs from the second by less than \(6m\), and from the third by less than \(2m\). If the third is largest the second is below \(3m\), whence the third is below \(11m\). Otherwise it is below \(7m\). The three consecutive values recover \(S^{\lfloor h/3\rfloor}P\) by sums and differences with coefficients of magnitude at most one.

Since \(\det S=1\), \(N\) is unchanged and the sum of absolute cubic coefficients is 14, giving \(14\cdot15^3=47250\). If the hypotheses hold also for \(P+e_3,P+2e_3\), their second difference of \(N\) is \(2x+4y+6z+6\). This bounds \(x<10^5m^3\) even though the stopping times can differ.

## Limits

CHECKED · A bound on the invariant for just one orbit need not bound the original coordinates. Backward iterates can grow with the same determinant. The two extra translates convert it into a positive linear form.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no concrete use. Applying this to a blocking flow would require commuting companions and an exactly preserved quantity whose finite differences control the pressure defect. No such quantity was identified.
