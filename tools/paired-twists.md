---
name: Positive transfer traces from opposite twist planes
does: Combines four twisted partitions into one positive spectral trace in any choice of time.
use_when: A neutral projection loses unit multiplicities when the time axis changes.
kind: algebraic
field: Lattice gauge theory
status: proved
checked: CHECKED by hand via the two-term character transform
source: https://zenodo.org/records/25865778/files/neutral-gap.pdf#page=7 · K. Rémondière, §6, (10) and Corollary 4
found: 2027-01-01
---

## Statement

**PROVED.** On a periodic four-dimensional SU(2) Wilson lattice with uniform $\beta\ge0$, lengths at least three, let $Z_B$ have a center sign on the stack at the two last coordinates of each marked plane $ij$ of $B$. Pair $01$ with $23$, $02$ with $13$, and $03$ with $12$. For each pair choose one symmetric weight on its bits,
$$
 P(a,b)=\mathbf1_{a=b=0},\quad B_+(a,b)=1/2,\quad D(a,b)=(-1)^{ab}/2 .
$$
The sum of all twist partitions weighted by the product of the three choices is a trace of a positive direct sum in every time direction, with the ordinary vacuum as a top state. In each pair, the allowed magnetic and electric labels $(m,q)$ obey respectively $m=0$, $q=0$, $q=m$. In particular $DPP$ needs only $(Z_0+Z_{01}+Z_{23}-Z_{01,23})/2$.

## Why it works

**PROVED.** Every cut makes exactly one bit in each pair temporal. Transforming that bit against $(-1)^{aq}$ gives the indicated zero-one coefficients. For fixed spatial twist the electric projector is orthogonal and commutes with the positive transfer. Erasing all incident bits increases the partition since the sector traces are nonnegative. Erase successively in all directions, then take long roots in the original direction to compare top eigenvalues.

## Limits

**CHECKED.** A change of axes may permute the choices. The test includes magnetic backgrounds and may retain charged states. The coefficient classification in the paper also assumes integrality of nine axial entries in one cut and vacuum normalization in every cut.

## Tried on

- Yang–Mills mass gap (2027-01-01) · **ARGUED · Open.** Compare two durations with the same string and coupling. A large selected magnetic sector at long time already rejects a candidate. A string mixing P and B₊ has an isotropic cube obstruction given on p. 9.
