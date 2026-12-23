---
name: Rigidity by weighted cell sums
does: Force common horizontal and vertical tile increments to be proportional to tile side lengths.
use_when: Two sets of coordinate potentials induce identical differences on the pieces of a rectangular partition.
kind: rigidity
field: Discrete geometry
status: proved
checked: Codex checked the bilinear identity and sum of squares by hand
source: https://hexagonmath.org/2612.05700v1 §2 Lemma 2.1 and §8 Theorem 8.1, pp. 3 and 7
found: 2026-12-22
---

## Statement

PROVED. Dissect the \(W\)-by-\(H\) rectangle into finitely many axis-aligned squares of distinct positive integral sides \(i\) at integer lower corners \((x_i,y_i)\), with positive integral \(W,H\). Let integer functions \(\xi,\eta\) on the respective grid coordinates satisfy
\[
 z_i=\xi(x_i+i)-\xi(x_i)=\eta(y_i+i)-\eta(y_i).
\]
Then \(Wz_i=(\xi(W)-\xi(0))i\) for every tile. A single zero forces every \(z_i=0\).

## Why it works

CHECKED. Weight each unit cell by its column weight times its row weight. Summing first by squares gives the sum of products of the corresponding interval sums. Use the successive differences of \(\xi,\eta\) or constant ones. With total differences \(l,m\) this gives \(\sum z_i^2=lm,\ \sum iz_i=lH=Wm,\ \sum i^2=WH\). Consequently \(\sum(Wz_i-li)^2=0\). This also proves the assertion with real increments and repeated sizes when indexed by tile.

## Limits

The final inference fails in finite fields with isotropic sums of squares. The authors use integer rigidity before residue calculations. I did not replay their Lean development or the seven-deletion computer search.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), no direct use. Signed noncommuting holonomies do not telescope as scalar differences on both axes.
